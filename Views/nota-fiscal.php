<?php
function nf_h($v) { return htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8'); }
?>
<!DOCTYPE html>
<html lang="pt-BR"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Nota da compra <?= nf_h($nota['numero']) ?> - OVERTAKE</title>
<style>
body{font:15px Arial,sans-serif;color:#222;background:#f4f4f4;margin:0;padding:24px}.nota{max-width:850px;margin:auto;background:#fff;padding:36px;border:1px solid #ddd}
header{display:flex;justify-content:space-between;border-bottom:3px solid #e21b1b;padding-bottom:18px}h1{font-size:25px;margin:0}small{color:#666}
table{width:100%;border-collapse:collapse;margin:28px 0}th,td{padding:11px;border-bottom:1px solid #ddd;text-align:left}th{background:#f5f5f5}.num{text-align:right}.total{font-size:20px;font-weight:bold;text-align:right}.actions{text-align:right;margin:18px auto;max-width:850px}
button,a{padding:10px 16px;background:#e21b1b;color:white;border:0;text-decoration:none;cursor:pointer}
@media print{body{background:white;padding:0}.nota{border:0}.actions{display:none}}
</style></head><body>
<div class="actions"><button onclick="window.print()">Imprimir / Salvar PDF</button> <a href="index.php?url=minhas-compras">Voltar às compras</a></div>
<main class="nota">
<header><div><h1>OVERTAKE</h1><small>Comprovante detalhado da compra</small></div><div><strong>DOCUMENTO INTERNO</strong><br>Não substitui NF-e/NFC-e</div></header>
<h2>Nota da compra <?= nf_h($nota['numero']) ?></h2>
<p><strong>Data de emissão:</strong> <?= date('d/m/Y H:i', strtotime($nota['data_emissao'])) ?><br>
<strong>Pedido:</strong> #<?= (int)$nota['id_pedido'] ?><br>
<strong>Cliente:</strong> <?= nf_h($nota['nome']) ?><br>
<strong>E-mail:</strong> <?= nf_h($nota['email']) ?></p>
<table><thead><tr><th>SKU</th><th>Descrição</th><th>Qtd.</th><th class="num">Unitário</th><th class="num">Subtotal</th></tr></thead><tbody>
<?php foreach ($itensNota as $item): ?><tr><td><?= nf_h($item['sku']) ?></td><td><?= nf_h($item['descricao']) ?></td><td><?= (int)$item['quantidade'] ?></td><td class="num">R$ <?= number_format($item['valor_unitario'],2,',','.') ?></td><td class="num">R$ <?= number_format($item['subtotal'],2,',','.') ?></td></tr><?php endforeach; ?>
</tbody></table>
<p class="num">Subtotal: R$ <?= number_format($nota['subtotal'],2,',','.') ?><br>Frete: R$ <?= number_format($nota['frete'],2,',','.') ?></p>
<p class="total">TOTAL: R$ <?= number_format($nota['valor_total'],2,',','.') ?></p>
<small>Documento gerado pelo sistema OVERTAKE para controle e consulta da compra.</small>
</main></body></html>
