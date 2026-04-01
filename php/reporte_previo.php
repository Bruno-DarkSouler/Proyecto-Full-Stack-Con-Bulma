<?php
    session_start();


    $datos_crudos = file_get_contents("php://input");

    $_SESSION["registros"] = $datos_crudos;

    echo "Ta bien";
?>