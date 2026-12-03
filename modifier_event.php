<?php
    require_once('php/connexion.php');

    if (isset($_POST['idEvent']) && isset($_POST['nomEvent']) && isset($_POST['particularite'])) {
        $idEvent = $_POST['idEvent'];
        $nomEvent = $_POST['nomEvent'];
        $particularite   = $_POST['particularite'];

        $sql = "UPDATE evenement SET nomEvent = :nomEvent, particularite = :particularite WHERE idEvent = :idEvent";
        $stmt = $bdd->prepare($sql);
        $stmt->bindParam(':idEvent', $idEvent);
        $stmt->bindParam(':nomEvent', $nomEvent);
        $stmt->bindParam(':particularite', $particularite);

        if ($stmt->execute()) {
            echo "L'évenement a été modifié avec succès.";
        } else {
            echo "Erreur lors de la modification de l'évenement.";
        }
    }

    header('Location: index.php'); // Rediriger vers la page principale après la modification
    exit;
?>
