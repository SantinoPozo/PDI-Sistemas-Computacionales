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
    for($i=0;$i<sizeof($lineasDeProduccion);$i++){
        if($lineasDeProduccion[$i]==$cantidad){
            return true;
        }
    }
}

function lineaMaxima($lineasDeProduccion){
    $mayor=0;
    for($i=0; $i<sizeof($lineasDeProduccion)-1; $i++){
        $mayor=lineaMayor($lineasDeProduccion[$i], $lineasDeProduccion[$i+1]);
    }
    return $mayor;
}

function totalDeRecursos($lineasDeProduccion){
    $suma=0;
    for($i=0; $i<sizeof($lineasDeProduccion)-1; $i++){
        $suma+=$lineasDeProduccion[$i];
    }
    return $suma;
}

function produccionEnParaleloHOF(int $cantidad, int $lineasDeProduccion){
    $multi=0;
    for($i=0; $i<$lineasDeProduccion; $i++){
        $multi=sumarRecursos($cantidad, $multi);
    }
    return $multi;
}

function produccionReplicadaHOF(int $base, int $nivel){
    $poten=1;
    for($i=0; $i<$nivel; $i++){
        $poten=produccionEnParaleloHOF($base, $poten);
    }
    return $poten;
}

function lineasEnCrecimiento($lineasDeProduccion){
    $lineasCrecimiento[0]=$lineasDeProduccion[0];
    $j=0;
    for($i=0; $i<sizeof($lineasDeProduccion)-1; $i++){
        if(tieneMasRecursos($lineasDeProduccion[$i+1], $lineasCrecimiento[$j])){
            $lineasCrecimiento[$j+1]=$lineasDeProduccion[$i+1];
            $j++;
        }
    }
    return $lineasCrecimiento;
}

function procesarEnCadena(int $x, int $ciclos, callable $proceso, int $valorInicial){
    $x=$proceso($valorInicial, $ciclos);
    return $x;
}
#$pepe=lineasEnCrecimiento([1,2,4,1,6,2,5,9,10]);
$pepe=procesarEnCadena(2,4,'produccionEnParaleloHOF',4);
echo $pepe;
?>