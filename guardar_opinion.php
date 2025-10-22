<?php
header("Content-Type: application/json; charset=UTF-8");

// Datos de conexión
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "gastronomia_usa2";

// Crear conexión
$conn = new mysqli($servername, $username, $password, $dbname);
$conn->set_charset("utf8");

// Verificar conexión
if ($conn->connect_error) {
    echo json_encode(["success" => false, "message" => "Error de conexión: " . $conn->connect_error]);
    exit;
}

// Leer datos enviados por JavaScript
$data = json_decode(file_get_contents("php://input"), true);
file_put_contents("debug.json", json_encode($data, JSON_PRETTY_PRINT));


if (
    isset($data["usuario"]["nombre_usuario"]) &&
    isset($data["usuario"]["correo"]) &&
    isset($data["usuario"]["carrera_universitaria"]) &&
    isset($data["platillo"]) &&
    isset($data["valoracion"]) &&
    isset($data["comentario"])
) {
    $nombre = $conn->real_escape_string($data["usuario"]["nombre_usuario"]);
    $correo = $conn->real_escape_string($data["usuario"]["correo"]);
    $carrera = $conn->real_escape_string($data["usuario"]["carrera_universitaria"]);
    $platillo = $conn->real_escape_string($data["platillo"]);
    $valoracion = intval($data["valoracion"]);
    $comentario = $conn->real_escape_string($data["comentario"]);

    $sql = "INSERT INTO opiniones (nombre_usuario, correo, carrera_universitaria, platillo, valoracion, comentario)
            VALUES ('$nombre', '$correo', '$carrera', '$platillo', $valoracion, '$comentario')";

    if ($conn->query($sql)) {
        echo json_encode(["success" => true, "message" => "Opinión guardada correctamente"]);
    } else {
        echo json_encode(["success" => false, "message" => "Error al guardar: " . $conn->error]);
    }
} else {
    echo json_encode(["success" => false, "message" => "Datos incompletos"]);
}

$conn->close();
?>
