<?php
    require_once('php/connexion.php');

    if (isset($_POST['idRole'])) {
        $idRole = $_POST['idRole'];

        try {
            // Démarrer une transaction pour garantir que les deux suppressions réussissent ensemble
            $bdd->beginTransaction();

            // Suppression de l'association dans la table appartenir
            $sqlAppartenir = "DELETE FROM appartenir WHERE idRole = :idRole";
            $stmtAppartenir = $bdd->prepare($sqlAppartenir);
            $stmtAppartenir->bindParam(':idRole', $idRole);
            $stmtAppartenir->execute();

            // Suppression du rôle dans la table role
            $sqlRole = "DELETE FROM role WHERE idRole = :idRole";
            $stmtRole = $bdd->prepare($sqlRole);
            $stmtRole->bindParam(':idRole', $idRole);
            $stmtRole->execute();

            // Valider la transaction si les deux requêtes ont réussi
            $bdd->commit();
            echo "Le rôle a été supprimé avec succès.";
        } catch (Exception $e) {
            // Annuler la transaction en cas d'erreur
            $bdd->rollBack();
            echo "Erreur lors de la suppression du rôle : " . $e->getMessage();
        }
    }

    // Rediriger vers la page principale après la suppression
    header('Location: index.php');
    exit;
?>
