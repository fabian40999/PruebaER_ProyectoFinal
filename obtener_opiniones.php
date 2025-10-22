<?php
header("Content-Type: application/json; charset=UTF-8");

$conn = new mysqli("localhost", "root", "", "gastronomia_usa2");
$conn->set_charset("utf8");

if ($conn->connect_error) {
    echo json_encode(["success" => false, "message" => "Error de conexión"]);
    exit;
}

$sql = "SELECT * FROM opiniones ORDER BY fecha_publicacion DESC";
$result = $conn->query($sql);

$opiniones = [];

if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $opiniones[] = $row;
    }
}

echo json_encode(["success" => true, "data" => $opiniones]);

$conn->close();
?>
