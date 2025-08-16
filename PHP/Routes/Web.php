<?php
$uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
$method = $_SERVER['REQUEST_METHOD'];
$controller = new ClienteController();
header('Content-Type: application/json; charset=utf-8');

// Log para depuración
error_log("URI: " . $uri . " | METHOD: " . $method);

if (preg_match('#/clientes/?$#', $uri)) {
    switch ($method) {
        case 'GET':
            $controller->index();
            DataBase::desconectar($controller);
            break;
        case 'POST':
            $controller->insertar();
            DataBase::desconectar($controller);
            break;
        default:
            http_response_code(405);
            echo json_encode(['error' => 'Método no permitido']);
            break;
    }
} elseif (preg_match('#/clientes/(\d+)/?$#', $uri, $matches)) {
    switch ($method) {
        case 'PUT':
            $id = $matches[1];
            $controller->actualizar($id);
            DataBase::desconectar($controller);
            break;
        case 'DELETE':
            $id = $matches[1];
            $controller->eliminar($id);
            DataBase::desconectar($controller);
            break;
        default:
            http_response_code(405);
            echo json_encode(['error' => 'Método no permitido']);
            break;
    }
} else {
    http_response_code(404);
    echo json_encode(['error' => 'Ruta no encontrada']);
    echo $uri;
}
