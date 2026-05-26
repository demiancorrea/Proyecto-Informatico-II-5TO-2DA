<html>
<?php
    require "conexion.php";
?>

<form method="post">
    <button type="submit" name="pokemon">
        Obtener pokemon random
    </button>
</form>

<?php

if (isset($_POST['pokemon'])){

    require "obtener_carta.php";
}
?>
</html>