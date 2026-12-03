<?php
    require_once('php/connexion.php');

    if (isset($_POST['nomEvent']) && isset($_POST['particularite'])) {
        $nomEvent = $_POST['nomEvent'];
        $particularite = $_POST['particularite'];

        $sql = "INSERT INTO evenement (nomEvent, particularite) VALUES (:nomEvent, :particularite)";
        $stmt = $bdd->prepare($sql);
        $stmt->bindParam(':nomEvent', $nomEvent);
        $stmt->bindParam(':particularite', $particularite);

        if ($stmt->execute()) {
            echo "L'évenement' a été ajouté avec succès.";
        } else {
            echo "Erreur lors de l'ajout de l'évenement.";
        }
    }

    header('Location: index.php'); // Rediriger vers la page principale après l'ajout
    exit;
?>
