<?php
require_once '/laragon/www/APIS/PHP/Config/DataBase.php';

class ClienteModel
{
    public static function todos()
    {
        $db = DataBase::conectar();
        $stmt = $db->prepare("SELECT * FROM cliente");
        $stmt->execute(); // Ejecuta la consulta
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public static function insertar($Nombre, $Producto, $Especificaciones)
    {
        $db = DataBase::conectar();
        $stmt = $db->prepare("INSERT INTO cliente (Nombre, Producto, Especificaciones) VALUES (?, ?, ?)");
        $stmt->bindParam(1, $Nombre);
        $stmt->bindParam(2, $Producto);
        $stmt->bindParam(3, $Especificaciones);
        return $stmt->execute(); // Devuelve true o false
    }

    public static function actualizar($id, $Nombre, $Producto, $Especificaciones)
    {
        $db = DataBase::conectar();
        $stmt = $db->prepare("UPDATE cliente SET Nombre = ?, Producto = ?, Especificaciones = ? WHERE id_cliente = ?");
        $stmt->bindParam(1, $Nombre);
        $stmt->bindParam(2, $Producto);
        $stmt->bindParam(3, $Especificaciones);
        $stmt->bindParam(4, $id);
        return $stmt->execute(); // Devuelve true o false
    }

    public static function eliminar($id)
    {
        $db = DataBase::conectar();
        $stmt = $db->prepare("DELETE FROM cliente WHERE id_cliente = ?");
        $stmt->bindParam(1, $id);
        return $stmt->execute(); // Devuelve true o false
    }
}
