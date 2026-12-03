<?ph<?php
    //Recuperation des données du formulaire 
    $nomJoueur = $_POST['nomJoueur'];
    //Connexion à la BD 
    require_once('php/connexion.php');
    //On stocke notre requete dans une variable sql
    $sql="INSERT INTO joueur(nomJoueur) VALUES ('$nomJoueur')
        " ;
    //On envoie la requete à la base de données et on stocke le nombre d'enregistrements dans $nombre.
    //$nombre vaut 0 si l'enregistrement a échoué
    $nombre = $bdd-> exec($sql);
    //Deconnexion de la BD
    unset($bdd);
?>

<!DOCTYPE html>
<html>
<head>
    <title>cible</title>
</head>
<body>
    <h1>Cible du formulaire</h1>
    <h2>Page attestant de la requete d'insertion</h2>
    <?php 
        if ($nombre==0){echo "<p>l'enregistrement a échoué </p>";}
        else header('Location: index.php'); // Rediriger vers la page principale après la modification
    exit;        
     ?>
</body>
</html>
