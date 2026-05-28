<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TP 5 - Pensar y luego codear</title>
</head>
<body>
    <h1>Adivina la Carta</h1>
    <p><?php echo $mensaje;?></p>
    <?php if($mostrarForm){?>
    <form action="index.php" method="post">
        <input type="text" name="cartaUsuario"><br>
        <input type="hidden" name="intentos" value="<?php echo $intentos;?>"><br>
        <input type="submit" value="Subir"><br>
    </form>
    <?php }?>
</body>
</html>