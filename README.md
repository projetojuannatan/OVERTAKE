# OVERTAKE

## Atualização: SKU e nota da compra

1. Para uma instalação nova, importe `overtake.sql` no MySQL/MariaDB.
2. Para uma instalação antiga, faça backup e execute `migracao_atualizacao.sql` uma única vez. O script presume a estrutura antiga descrita no projeto (inclusive `cliente`.`e-mail` e `produto`.`id_marca`).
3. Configure a conexão em `config/database.php` ou pelas variáveis `DB_HOST`, `DB_NAME`, `DB_USER` e `DB_PASS`.
4. Os SKUs são gerados automaticamente no cadastro, são únicos e aparecem na listagem administrativa.
5. Após a compra, o sistema grava pedido, itens, pagamento, nota e itens da nota em uma transação. O cliente pode abrir e imprimir o documento pela tela de conclusão ou pelo histórico de compras.

**Atenção fiscal:** o documento gerado pelo projeto é um comprovante/nota interna para impressão. Ele não é uma NF-e ou NFC-e autorizada pela SEFAZ e não substitui emissão fiscal oficial. Para isso é necessária integração com serviço fiscal, certificado digital e dados tributários da empresa/produtos.

**Ambiente:** PHP com PDO MySQL e MariaDB/MySQL com suporte a InnoDB.
