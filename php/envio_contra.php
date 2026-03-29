<?php
    require_once("./sistema.php");

    $datos_crudos = file_get_contents("php://input");

    $datos = json_decode($datos_crudos, true);

    $alerta_numero = true;
    $alerta_caracteres = true;
    $alerta_mayusculas = true;
    $alerta_especiales = true;

    if(strlen($datos["contra"]) < 8 ){
        $alerta_caracteres = false;
    }

    for($i = 0; $i < 10; $i++){
        if(str_contains($datos["contra"], (string) $i)){
            $alerta_numero = false;
            break;
        }
    }

    if(strtolower($datos["contra"]) == $datos["contra"]){
        $alerta_mayusculas = false;
    }

    if(
        str_contains($datos["contra"], "@") ||
        str_contains($datos["contra"], "!") ||
        str_contains($datos["contra"], "#") ||
        str_contains($datos["contra"], "$") ||
        str_contains($datos["contra"], "%") ||
        str_contains($datos["contra"], "^") ||
        str_contains($datos["contra"], "&") ||
        str_contains($datos["contra"], "*") ||
        str_contains($datos["contra"], "(") ||
        str_contains($datos["contra"], ")") ||
        str_contains($datos["contra"], "-") ||
        str_contains($datos["contra"], "_") ||
        str_contains($datos["contra"], ".") ||
        str_contains($datos["contra"], ",") ||
        str_contains($datos["contra"], ";") ||
        str_contains($datos["contra"], ":") ||
        str_contains($datos["contra"], "<") ||
        str_contains($datos["contra"], ">")
    ){
        $alerta_especiales = false;
    }

    if(
        $alerta_caracteres ||
        $alerta_especiales ||
        $alerta_mayusculas ||
        $alerta_numero
    ){
        echo "Se ha producido un error";
    }else{
        
        $resultado = consultaInsert($conexion, "INSERT INTO `contrasena`(`valor`) VALUES (?);", "s", [sha1($datos["contra"])]);
    
        echo $datos["contra"];
    }

?>