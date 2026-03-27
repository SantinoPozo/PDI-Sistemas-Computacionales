<?php
function sumarRecursos($a, $b){
    return $a+$b;
}

function tieneMasRecursos($a, $b){
    if($a>$b){
        return true;
    } else {
        return false;
    }
}

function lineaMayor($a, $b){
    if($a>$b){
        return $a;
    } else {
        return $b;
    }
}

function existeLineaConRecursos($lineasDeProduccion, $cantidad){
    for($i=0;$i<$lineasDeProduccion.length;$i++){
        if($lineasDeProduccion[$i]==$cantidad){
            return true;
        }
    }
}

function lineaMaxima($lineasDeProduccion){
    $mayor=0;
    for($i=0; $i<$lineasDeProduccion.length-1; $i++){
        $mayor=lineaMayor($lineasDeProduccion[i], $lineasDeProduccion[i+1]);
    }
    return $mayor;
}

function totalDeRecursos($lineasDeProduccion){
    $suma=0;
    for($i=0; $i<$lineasDeProduccion.length-1; $i++){
        $suma+=$lineasDeProduccion[i];
    }
    return $suma;
}

function produccionEnParalelo(int $cantidad, int $lineasDeProduccion){
    $multi=0;
    for($i=0; $i<$lineasDeProduccion; $i++){
        $multi=sumarRecursos($cantidad, $multi);
    }
    return $multi;
}

function produccionReplicada(int $base, int $nivel){
    $poten=1;
    for($i=0; $i<$nivel; $i++){
        $poten=produccionEnParalelo($base, $poten);
    }
    return $poten;
}

function lineasEnCrecimiento(int $lineasDeProduccion){
    $lineasEnCrecimiento = 0;
}
$pepe=produccionReplicada(28,4);
echo $pepe;
?>