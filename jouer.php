<?php
// Récupération des données du formulaire
$nomJoueur = $_POST['nomJoueur'];

// Connexion à la base de données
require_once('php/connexion.php'); // Assurez-vous que 'connexion.php' définit la variable `$bdd` pour la connexion PDO

// Requête préparée pour vérifier si le pseudo existe dans la base de données
$stmt = $bdd->prepare("SELECT * FROM joueur WHERE nomJoueur = :nomJoueur");
$stmt->bindParam(':nomJoueur', $nomJoueur);
$stmt->execute();

// Vérifier si un enregistrement est trouvé et redirige vers la bonne page si le pseudo est bon
if ($stmt->fetch()) {
    echo "Le compte à été trouvé avec succès.";
    header('Location: partie.php');
} else {
    echo "Erreur lors de la verification du compte.";
    header('Location: index.php');
}
unset($bdd)
?>
