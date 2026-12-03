<?php
    require_once('php/connexion.php');

    if (isset($_POST['idRole']) && isset($_POST['nomRole']) && isset($_POST['details'])) {
        $idRole = $_POST['idRole'];
        $nomRole = $_POST['nomRole'];
        $details = $_POST['details'];

        $sql = "UPDATE role SET nomRole = :nomRole, details = :details WHERE idRole = :idRole";
        $stmt = $bdd->prepare($sql);
        $stmt->bindParam(':idRole', $idRole);
        $stmt->bindParam(':nomRole', $nomRole);
        $stmt->bindParam(':details', $details);

        if ($stmt->execute()) {
            echo "Le rôle a été modifié avec succès.";
        } else {
            echo "Erreur lors de la modification du rôle.";
        }
    }

    header('Location: index.php'); // Rediriger vers la page principale après la modification
    exit;
?>
