<?php
// controller/PagamentoController.php

class PagamentoController {

    public function __construct() {
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }
    }

    /**
     * Exibe a tela de Checkout/Pagamento contendo as 3 opções (Cartão, PIX e Boleto)
     */
    public function index() {
        // =====================================================================
        // OBRIGAÇÃO DE LOGIN: Se o usuário não estiver logado, bloqueia o acesso
        // =====================================================================
        if (!isset($_SESSION['usuario_id'])) {
            header('Location: index.php?url=login');
            exit();
        }

        // [CENTRALIZADO NO CONTROLLER]: Bloqueio preventivo de segurança se o carrinho estiver vazio
        if (empty($_SESSION['carrinho'])) {
            header('Location: index.php?url=carrinho');
            exit();
        }

        // [CENTRALIZADO NO CONTROLLER]: Prepara o nome sugerido para o cartão a partir da sessão do usuário logado
        $nomeSugerido = isset($_SESSION['usuario_nome']) ? strtoupper(htmlspecialchars($_SESSION['usuario_nome'])) : '';

        // Recalcula os totais para exibição na barra lateral da View
        $subtotal = 0;
        foreach ($_SESSION['carrinho'] as $item) {
            $subtotal += $item['preco'] * $item['quantidade'];
        }

        $portesEnvio = $subtotal > 0 ? 4.99 : 0.00;
        $totalGeral = $subtotal + $portesEnvio;

        $tituloPagina = "OVERTAKE - Pagamento Seguro";

        // Carrega a View estrutural do Front-End (que irá apenas renderizar as variáveis locais prontas acima)
        if (file_exists(__DIR__ . '/../views/pagamento.php')) {
            require_once __DIR__ . '/../views/pagamento.php';
        } else {
            die("Erro crítico: O arquivo 'views/pagamento.php' não foi encontrado.");
        }
    }

    /**
     * Intercepta a submissão do formulário de pagamento, processa no banco e limpa carrinho
     */
    public function finalizar() {
        if (empty($_SESSION['usuario_id'])) {
            header('Location: index.php?url=login'); exit();
        }
        if ($_SERVER['REQUEST_METHOD'] !== 'POST' || empty($_SESSION['carrinho']) || !is_array($_SESSION['carrinho'])) {
            header('Location: index.php?url=carrinho'); exit();
        }

        $metodo = $_POST['forma_pagamento_selecionada'] ?? $_POST['metodo_pagamento'] ?? 'cartao';
        if (!in_array($metodo, ['cartao', 'pix', 'boleto'], true)) $metodo = 'cartao';

        $db = Database::getConexao();
        $itens = [];
        $subtotal = 0.0;
        try {
            // Revalida preços e estoque no banco; não confia nos valores guardados na sessão.
            foreach ($_SESSION['carrinho'] as $idProduto => $item) {
                $idProduto = (int)$idProduto;
                $qtd = max(1, (int)($item['quantidade'] ?? 1));
                $q = $db->prepare('SELECT id_produto, sku, nome, preco, estoque FROM produto WHERE id_produto = ?');
                $q->execute([$idProduto]);
                $produto = $q->fetch(PDO::FETCH_ASSOC);
                if (!$produto || (int)$produto['estoque'] < $qtd) {
                    throw new RuntimeException('Produto indisponível ou estoque insuficiente: ' . ($produto['nome'] ?? $idProduto));
                }
                $preco = (float)$produto['preco'];
                $linha = $preco * $qtd;
                $subtotal += $linha;
                $itens[] = ['produto'=>$produto, 'quantidade'=>$qtd, 'preco'=>$preco, 'subtotal'=>$linha];
            }
            if ($subtotal <= 0) throw new RuntimeException('Carrinho vazio.');
            $frete = 4.99;
            $total = $subtotal + $frete;
            $db->beginTransaction();

            $status = 'Pendente'; // Sem gateway de pagamento integrado, não marcar como pago automaticamente.
            $q = $db->prepare('INSERT INTO pedido (data_pedido, valor_total, status, id_cliente) VALUES (NOW(), ?, ?, ?)');
            $q->execute([$total, $status, (int)$_SESSION['usuario_id']]);
            $idPedido = (int)$db->lastInsertId();

            $qItem = $db->prepare('INSERT INTO item_pedido (id_pedido,id_produto,quantidade,preco_unitario,subtotal) VALUES (?,?,?,?,?)');
            $qEstoque = $db->prepare('UPDATE produto SET estoque = estoque - ? WHERE id_produto = ? AND estoque >= ?');
            foreach ($itens as $linha) {
                $qItem->execute([$idPedido, $linha['produto']['id_produto'], $linha['quantidade'], $linha['preco'], $linha['subtotal']]);
                $qEstoque->execute([$linha['quantidade'], $linha['produto']['id_produto'], $linha['quantidade']]);
                if ($qEstoque->rowCount() !== 1) throw new RuntimeException('Estoque alterado durante a compra. Tente novamente.');
            }

            $q = $db->prepare('INSERT INTO pagamento (forma_pagamento,status_pagamento,valor_pago,data_pagamento,id_pedido) VALUES (?,?,?,NOW(),?)');
            $q->execute([strtoupper($metodo), $status, $total, $idPedido]);

            $numeroNota = 'OVT-' . date('Ymd') . '-' . str_pad((string)$idPedido, 8, '0', STR_PAD_LEFT);
            $q = $db->prepare('INSERT INTO nota_fiscal (numero,data_emissao,subtotal,frete,valor_total,id_pedido) VALUES (?,NOW(),?,?,?,?)');
            $q->execute([$numeroNota, $subtotal, $frete, $total, $idPedido]);
            $idNota = (int)$db->lastInsertId();
            $qNota = $db->prepare('INSERT INTO item_nota_fiscal (sku,descricao,quantidade,valor_unitario,subtotal,id_nota) VALUES (?,?,?,?,?,?)');
            foreach ($itens as $linha) {
                $qNota->execute([$linha['produto']['sku'], $linha['produto']['nome'], $linha['quantidade'], $linha['preco'], $linha['subtotal'], $idNota]);
            }
            $db->commit();
            $_SESSION['carrinho'] = [];
            header('Location: index.php?url=pedido-concluido&id=' . $idPedido . '&metodo=' . urlencode($metodo) . '&total=' . urlencode((string)$total));
            exit();
        } catch (Throwable $e) {
            if ($db->inTransaction()) $db->rollBack();
            error_log('Falha ao finalizar pedido: ' . $e->getMessage());
            $_SESSION['erro_pagamento'] = $e instanceof RuntimeException ? $e->getMessage() : 'Não foi possível concluir a compra. Verifique o banco de dados.';
            header('Location: index.php?url=carrinho'); exit();
        }
    }

    public function notaFiscal() {
        if (empty($_SESSION['usuario_id'])) {
            header('Location: index.php?url=login'); exit();
        }
        $idPedido = (int)($_GET['id'] ?? 0);
        if ($idPedido <= 0) { http_response_code(400); exit('Pedido inválido.'); }
        $db = Database::getConexao();
        $q = $db->prepare('SELECT n.*, p.id_cliente, p.status, c.nome, c.email AS email
            FROM nota_fiscal n JOIN pedido p ON p.id_pedido=n.id_pedido
            JOIN cliente c ON c.id_cliente=p.id_cliente
            WHERE n.id_pedido=? AND p.id_cliente=? LIMIT 1');
        $q->execute([$idPedido, (int)$_SESSION['usuario_id']]);
        $nota = $q->fetch(PDO::FETCH_ASSOC);
        if (!$nota) { http_response_code(404); exit('Nota não encontrada.'); }
        $q = $db->prepare('SELECT sku,descricao,quantidade,valor_unitario,subtotal FROM item_nota_fiscal WHERE id_nota=?');
        $q->execute([$nota['id_nota']]);
        $itensNota = $q->fetchAll(PDO::FETCH_ASSOC);
        require __DIR__ . '/../views/nota-fiscal.php';
    }

    /**
     * Prepara as strings complexas de pagamento (PIX Copia-e-Cola / Linha do Boleto)
     * e renderiza a view final sem lógica pesada dentro do HTML
     */
    public function pedidoConcluido() {
        // =====================================================================
        // OBRIGAÇÃO DE LOGIN: Protege o recibo contra visualização externa maliciosa
        // =====================================================================
        if (!isset($_SESSION['usuario_id'])) {
            header('Location: index.php?url=login');
            exit();
        }

        // Captura os dados via GET aplicando filtros de higienização
        $idPedido = filter_input(INPUT_GET, 'id', FILTER_SANITIZE_NUMBER_INT) ?? '0000';
        $metodo   = filter_input(INPUT_GET, 'metodo', FILTER_SANITIZE_SPECIAL_CHARS) ?? 'cartao';
        $total    = filter_input(INPUT_GET, 'total', FILTER_VALIDATE_FLOAT) ?? 0.00;

        // Processamento lógico para a String dinâmica do PIX Copia-e-Cola estruturado
        $chavePix = "pix@overtake.com.br";
        $nomeLoja = "OVERTAKE LTDA";
        $cidadeLoja = "RIO DE JANEIRO";
        $valorFormatado = number_format($total, 2, '.', '');

        $payloadParcial = "00020101021226" . strlen($chavePix) + 22 . "0014br.gov.bcb.pix01" . strlen($chavePix) . $chavePix . "52040000530398654" . strlen($valorFormatado) . $valorFormatado . "5802BR59" . sprintf("%02d", strlen($nomeLoja)) . $nomeLoja . "60" . sprintf("%02d", strlen($cidadeLoja)) . $cidadeLoja . "62070503***6304";
        
        // Simulação matemática do algoritmo polinomial para assinar a string
        $pixCopiaCola = $payloadParcial . $this->calcularCRC16($payloadParcial);

        // Processamento lógico para a linha digitável do Boleto de Teste
        $boletoLinhaDigitavel = "34191.79001 01043.513184 91020.150008 7 983200000" . str_replace(['.', ','], '', number_format($total, 2, '', ''));

        $tituloPagina = "OVERTAKE - Pedido #" . $idPedido . " Concluído";

        // Inclui a View estrutural do Front-End (que irá apenas renderizar as variáveis locais prontas acima)
        if (file_exists(__DIR__ . '/../views/pedido-concluido.php')) {
            require_once __DIR__ . '/../views/pedido-concluido.php';
        } else {
            die("Erro crítico: O arquivo 'views/pedido-concluido.php' não foi encontrado.");
        }
    }

    /**
     * Algoritmo polinomial CRC16 CCITT (0x1021)
     * Essencial para que os aplicativos de bancos não rejeitem a string do PIX.
     */
    private function calcularCRC16($texto) {
        $crc = 0xFFFF;
        for ($c = 0; $c < strlen($texto); $c++) {
            $crc ^= (ord($texto[$c]) << 8);
            for ($i = 0; $i < 8; $i++) {
                if ($crc & 0x8000) {
                    $crc = ($crc << 1) ^ 0x1021;
                } else {
                    $crc = $crc << 1;
                }
            }
        }
        return strtoupper(sprintf('%04x', $crc & 0xFFFF));
    }
}