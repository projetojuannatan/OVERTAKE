<?php
class Database {
    private static $conexao = null;

    public static function getConexao() {
        if (self::$conexao === null) {
            $host = 'sql111.infinityfree.com';
            $dbName = 'if0_43577992_overtake';
            $username = 'if0_43577992';
            $password = 'Natan77111';

            try {
                self::$conexao = new PDO(
                    "mysql:host={$host};dbname={$dbName};charset=utf8mb4",
                    $username,
                    $password,
                    [
                        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                        PDO::ATTR_EMULATE_PREPARES => false
                    ]
                );
            } catch (PDOException $e) {
                error_log('Falha na conexão com o banco OVERTAKE: ' . $e->getMessage());
                http_response_code(500);
                exit('Não foi possível conectar ao banco de dados. Verifique as configurações.');
            }
        }
        return self::$conexao;
    }
}