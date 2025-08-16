<?php
require_once __DIR__ . '/../Model/Cliente.Model.php';

class ClienteController
{
    public function index()
    {
        $clientes = ClienteModel::todos();
        header('Content-Type: application/json');
        echo json_encode($clientes);
    }

    public function insertar()
    {
        $input = json_decode(file_get_contents('php://input'), true);
        // Validar que todos los campos estén presentes
        if (
            !isset($input['Nombre']) ||
            !isset($input['Producto']) ||
            !isset($input['Especificaciones'])
        ) {
            http_response_code(400);
            echo json_encode(['error' => 'Faltan datos']);
            return;
        }

        $exito = ClienteModel::insertar($input['Nombre'], $input['Producto'], $input['Especificaciones']);
        if ($exito) {
            http_response_code(201);
            echo json_encode(['mensaje' => 'Cliente insertado correctamente']);
        } else {
            http_response_code(500);
            echo json_encode(['error' => 'Error al insertar el cliente']);
        }
    }

    public function actualizar($id)
    {
        $input = json_decode(file_get_contents('php://input'), true);
        // Validar que todos los campos estén presentes
        if (
            !isset($id) ||
            !isset($input['Nombre']) ||
            !isset($input['Producto']) ||
            !isset($input['Especificaciones'])
        ) {
            http_response_code(400);
            echo json_encode(['error' => 'Faltan datos']);
            return;
        }

        $exito = ClienteModel::actualizar(
            $id,
            $input['Nombre'],
            $input['Producto'],
            $input['Especificaciones']
        );
        if ($exito) {
            http_response_code(200);
            echo json_encode(['mensaje' => 'Cliente actualizado correctamente']);
        } else {
            http_response_code(500);
            echo json_encode(['error' => 'Error al actualizar el cliente']);
        }
    }

    public function eliminar($id)
    {
        $input = json_decode(file_get_contents('php://input'), true);
        // Validar que el ID esté presente
        if (!isset($id)) {
            http_response_code(400);
            echo json_encode(['error' => 'Falta el ID del cliente']);
            return;
        }

        $exito = ClienteModel::eliminar($id);
        if ($exito) {
            http_response_code(200);
            echo json_encode(['mensaje' => 'Cliente eliminado correctamente']);
        } else {
            http_response_code(500);
            echo json_encode(['error' => 'Error al eliminar el cliente']);
        }
    }
}
