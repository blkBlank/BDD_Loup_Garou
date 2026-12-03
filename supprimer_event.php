<?php
    require_once('php/connexion.php');

    if (isset($_POST['idEvent'])) {
        $idEvent = $_POST['idEvent'];

        $sql = "DELETE FROM evenement WHERE idEvent = :idEvent";
        $stmt = $bdd->prepare($sql);
        $stmt->bindParam(':idEvent', $idEvent);

        if ($stmt->execute()) {
            echo "L'évenement a été supprimé avec succès.";
        } else {
            echo "Erreur lors de la suppression de l'évenement.";
        }
    }

    header('Location: index.php'); // Rediriger vers la page principale après la suppression
    exit;
?>