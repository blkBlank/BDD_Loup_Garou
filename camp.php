<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Interface des camps</title>
</head>
<body>
    <div class="moon"></div>
    <?php
        require_once('php/connexion.php');
        $sql='SELECT * FROM camp ORDER BY idCamp';
        $results = $bdd->query($sql);
        $camps = $results->fetchAll(PDO::FETCH_OBJ);
        unset($bdd);

        foreach ($camps as $c) {
            echo "<div class='bouton' id='btncamp' onclick='toggleContenu(this)'>$c->nomCamp</div>";
            echo "<div id='contenu-$c->idCamp' class='contenu-cache'>";
            echo "$c->conditions";

            // Formulaire de modification
            echo "<form method='POST' action='modifier_camp.php'>";
            echo "<input type='hidden' name='idCamp' value='$c->idCamp'>";
            echo "<label>Nom du camp :<input type='text' name='nomCamp' id='nomcampmodif' value='$c->nomCamp'></label><br>";
            echo "<label>Conditions :<textarea name='conditions' id='conditionmodif'>$c->conditions</textarea></label><br>";
            echo "<button type='submit' id='btnmodif'>Modifier</button>";
            echo "</form>";

            echo "</div>";
        }
    ?>

    <script>
        // Fonction pour afficher/masquer le contenu
        function toggleContenu(button) {
            var contenuId = button.nextElementSibling.id;
            var contenu = document.getElementById(contenuId);
            if (contenu.style.display === "none" || contenu.style.display === "") {
                contenu.style.display = "block";
            } else {
                contenu.style.display = "none";
            }
        }
    </script>

    <style>

        .contenu-cache {
            display: none;
            margin: 10px auto;
            width: 80%;
            max-width: 500px;
            background-color: #2b2b52;
            padding: 15px;
            border: 2px solid #444;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(255, 255, 255, 0.2);
            color: #d4d4d4;
            text-align: left;
        }
        
        #btncamp {
                    color: #ffffff;
                    font-weight: bold;
                    cursor: pointer;
                    width: 80%;
                    max-width: 400px;
                    padding: 2% 0.5%;
                    margin-bottom: 2px;
                    border: groove;
                    background-color: #2b2b52;
                    border-radius: 8px;
                    border-color: dimgray;
                    float: top;
                    text-align: center;
                    text-shadow: 0 0 10px rgba(255, 255, 255, 0.8);
        }

        .moon {
            width: 150px;
            height: 150px;
            background-color: #f0f0f0;
            border-radius: 50%;
            box-shadow: 0 0 20px 5px #f0f0f0;
            margin-top: 10%;
            margin-right: 25%;
            float: right;
            position: relative;
            z-index: 0;
        }

        .bouton:hover {
            background-color: #3f3f77;
            transform: scale(1.05);
            box-shadow: 0 0 15px rgba(255, 255, 255, 0.6);
        }
        #campsuppr {
            margin-left: 50%;
            margin-top: 0.5%;
        }
        #nomcampmodif {
            margin-left: 5%;
        }
        #conditionmodif {
            margin-left: 6%;
            margin-top: 1%;
        }
        #btnmodif {
            margin-left: 50%;
            margin-top: 0.5%;
            background-color: dimgray;
        }

        body {
            margin: 0;
            height: 100vh;
            background: linear-gradient(to bottom, #1e1e2e, #000);
        }

    </style>

</body>
</html>