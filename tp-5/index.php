<?php
$cartaCom="4 de copa";
$intentos_totales=5;
if(isset($_POST['cartaUsuario'])){
    $cartaUsuario=$_POST['cartaUsuario'];
    $intentos=$_POST['intentos'];
} else {
    $cartaUsuario="";
    $intentos=0;

}
$mensaje="";
$mostrarForm=true;
if($cartaUsuario==$cartaCom){
    $mensaje="¡Has acertado!";
    $mostrarForm=false;
} else {
    $intentos_totales=$intentos_totales-$intentos;
    if($intentos_totales==5){
        $mensaje="Ingrese una carta.";
    } else if($intentos_totales>0){
        $mensaje="Fallaste. Te quedan ".$intentos_totales." intentos.";
    } else {
        $mensaje="Perdiste. La respuesta era ".$cartaCom;
        $mostrarForm=false;
    }
    $intentos++;
}
include("vista.php");
?>