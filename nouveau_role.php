<?php
    require_once('php/connexion.php');

    if (isset($_POST['nomRole']) && isset($_POST['details']) && isset($_POST['idCamp'])) {
        $nomRole = htmlspecialchars($_POST['nomRole']);
        $details = htmlspecialchars($_POST['details']);
        $idCamp = (int) $_POST['idCamp'];

        // Calcul de l'ID automatiquement
        $stmt = $bdd->query("SELECT MAX(idRole) AS maxIdRole FROM role");
        $maxIdRole = $stmt->fetch(PDO::FETCH_OBJ)->maxIdRole;
        $newIdRole = $maxIdRole + 1;

        // Préparation et exécution de l'insertion
        $insert = $bdd->prepare("INSERT INTO role (idRole, nomRole, details) VALUES (?, ?, ?)");
        $insert->execute([$newIdRole, $nomRole, $details]);

        // Insertion dans la table appartenir pour relier le rôle et le camp
        $appartenir = $bdd->prepare("INSERT INTO appartenir (idRole, idCamp) VALUES (?, ?)");
        $appartenir->execute([$newIdRole, $idCamp]);

        echo "Nouveau rôle ajouté avec succès!";
    } else {
        echo "Tous les champs sont requis.";
    }

    // Rediriger vers la page principale après la suppression
    header('Location: index.php');
    exit;
?>

