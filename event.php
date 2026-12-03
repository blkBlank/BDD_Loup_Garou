<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Interface des événements</title>
</head>
<body>

    <div class="moon"></div>

    <?php
        require_once('php/connexion.php');
        $sql='SELECT * FROM evenement ORDER BY nomEvent';
        $results = $bdd->query($sql);
        $events = $results->fetchAll(PDO::FETCH_OBJ);
        unset($bdd);

        foreach ($events as $e) {
            echo "<div class='bouton' id='btnevent' onclick='toggleContenu(this)'>$e->nomEvent</div>";
            echo "<div id='contenu-$e->idEvent' class='contenu-cache'>";
            echo "$e->particularite";

            // Formulaire de suppression
            echo "<form method='POST' action='supprimer_event.php'>";
            echo "<input type='hidden' name='idEvent' value='$e->idEvent'>";
            echo "<button type='submit' id='eventsuppr' >Supprimer</button>";
            echo "</form>";

            // Formulaire de modification
            echo "<form method='POST' action='modifier_event.php'>";
            echo "<input type='hidden' name='idEvent' value='$e->idEvent'>";
            echo "<label>Nom de l'évenement :<input type='text' name='nomEvent' id='nomeventmodif' value='$e->nomEvent'></label><br>";
            echo "<label>Particularite :<textarea name='particularite' id='particularitemodif' >$e->particularite</textarea></label><br>";
            echo "<button type='submit' id='btnmodif' >Modifier</button>";
            echo "</form>";

            echo "</div>";
        }
    ?>

    <fieldset>
        <legend>Nouveau évenement</legend>
        <form method="POST" action="nouveau_event.php" id="ajoutevent">
            <p>
                <label>Nom de l'évènement :<input type="text" name="nomEvent" id="ajoutevent" value=""></label>
            </p>
            <p>
                <label>Particularité :<textarea name="particularite" id="ajoutparticularite"></textarea></label>
            </p>

            <input class="bouton" type="submit" id="btnajout" value="Ajouter">
        </form>
    </fieldset>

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

        body {
            margin: 0;
            height: 100vh;
            background: linear-gradient(to bottom, #1e1e2e, #000);
        }

        fieldset {
            background-color: #2b2b52;
            border: 2px solid dimgray;
            border-radius: 8px;
            box-shadow: 0 0 15px rgba(255, 255, 255, 0.3);
            padding: 20px;
            width: 80%;
            max-width: 500px;
            margin: 20px auto;
            color: #d4d4d4;
            text-align: left;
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

        legend {
            color: #ffffff;
            font-weight: bold;
            text-shadow: 0 0 10px rgba(255, 255, 255, 0.8);
            padding: 0 10px;
            border: 2px solid dimgray;
            border-radius: 8px;
            background-color: #3f3f77;
        }

        p {
            margin: 10px 0;
            color: #ffffff;
            font-weight: bold;
            text-shadow: 0 0 10px rgba(255, 255, 255, 0.8);
            padding: 0 10px;
            background-color: #2b2b52;
        }

        textarea{
            color: #ffffff;
            background-color: #3f3f77;
        }

        input{
            color: #ffffff;
            background-color: #3f3f77;
        }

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

        #btnevent {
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

        .bouton:hover {
            background-color: #3f3f77;
            transform: scale(1.05);
            box-shadow: 0 0 15px rgba(255, 255, 255, 0.6);
        }

        eventsuppr {
            margin-left: 50%;
            margin-top: 0.5%;
        }

        #nomeventmodif {
            margin-left: 5%;
        }

        #particularitemodif {
            margin-left: 8%;
            margin-top: 1%;
        }

        #btnmodif {
            margin-left: 50%;
            margin-top: 0.5%;
        }
        
        #ajoutevent{
            margin-left: 5%;
        }

        #ajoutparticularite{
            margin-left: 8%;
            margin-top: 1%;
        }
        
        #btnajout{
            margin-left: 50%;
        }

    </style>
</body>
</html>