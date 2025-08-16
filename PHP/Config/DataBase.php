<?php
class DataBase
{
    public static function conectar()
    {
        $pdo = new PDO('mysql:host=localhost;dbname=fabrica', 'root', '');
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        return $pdo;
    }
    public static function desconectar($pdo)
    {
        $pdo = null; // Cierra la conexión
    }
}
?>