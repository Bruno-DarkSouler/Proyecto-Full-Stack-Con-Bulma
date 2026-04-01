<?php
    require_once("./fpdf186/fpdf.php");
    session_start();

    $registros = json_decode($_SESSION["registros"], true);

    $pdf = new FPDF("P", "mm", "A4");

    $pdf->AddPage();

    $pdf->SetFont("Arial", "B", 16);

    foreach($registros as $registro){
        $texto = "Enviado el " . $registro["fecha"] . ": " . $registro["texto"];
        $pdf->MultiCell(160, 10, $texto);
    }
    $pdf->Output();

?>