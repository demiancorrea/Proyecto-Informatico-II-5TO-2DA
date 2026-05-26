<?php
$id_aleatorio = random_int(1, 5);

$sql = "SELECT c.*, i.historia, i.fecha_creación, i.serie 
        FROM cartas c
        INNER JOIN informacion i ON c.carta_id = i.carta_id
        WHERE c.carta_id = $id_aleatorio";

$resultado = $conexion->query($sql);

if ($resultado->num_rows > 0) {
    $carta = $resultado->fetch_assoc();

    echo "<h2>" . $carta['nombre_meme'] . "</h2>";
    echo "<b>Tipo:</b> " . $carta['tipo'] . "<br>";
    echo "<b>HP:</b> " . $carta["HP"] . "<br>";
    echo "<b>Habilidad:</b> " . ($carta["habilidad"] ?? 'Ninguna') . "<br>";
    echo "<b>Mecánica:</b> " . $carta["mecanica"] . "<br>";
    echo "<b>Generación:</b> " . $carta["generacion"] . "<br>";
    echo "<hr>";
    echo "<h3>Sobre el meme:</h3>";
    echo "<p>" . $carta['historia'] . "</p>";
    echo "<small>Serie: " . $carta['serie'] . " | Creado en: " . $carta['fecha_creación'] . "</small>";
    echo "<img src='img/" . $carta['carta_id'] . ".jpg' width='200'><br>";
} else {
    echo "No se encontró información para esta carta.";
}
?>