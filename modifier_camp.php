<?php
    require_once('php/connexion.php');

    if (isset($_POST['idCamp']) && isset($_POST['nomCamp']) && isset($_POST['conditions'])) {
        $idCamp = $_POST['idCamp'];
        $nomCamp = $_POST['nomCamp'];
        $conditions = $_POST['conditions'];

        $sql = "UPDATE camp SET nomCamp = :nomCamp, conditions = :conditions WHERE idCamp = :idCamp";
        $stmt = $bdd->prepare($sql);
        $stmt->bindParam(':idCamp', $idCamp);
        $stmt->bindParam(':nomCamp', $nomCamp);
        $stmt->bindParam(':conditions', $conditions);

        if ($stmt->execute()) {
            echo "Le rôle a été modifié avec succès.";
        } else {
            echo "Erreur lors de la modification du rôle.";
        }
    }

    header('Location: index.php'); // Rediriger vers la page principale après la modification
    exit;
?>
