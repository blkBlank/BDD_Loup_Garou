<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Interface des rôles</title>
</head>

<body>

    <div class="moon"></div>

        <?php
            require_once('php/connexion.php');
            $sql = 'SELECT * FROM role 
                    INNER JOIN appartenir
                        ON appartenir.idRole = role.idRole
                    JOIN camp
                        ON appartenir.idCamp = camp.idCamp
                    ORDER BY appartenir.idCamp, nomRole';
            $results = $bdd->query($sql);
            $roles = $results->fetchAll(PDO::FETCH_OBJ);
            unset($bdd);

            foreach ($roles as $r) {
                echo "<div class='bouton' id='btnrole' onclick='toggleContenu(this)'>$r->nomRole</div>";
                echo "<div id='contenu-$r->idRole' class='contenu-cache'>";
                echo "$r->details";

                // Formulaire de suppression
                echo "<form method='POST' action='supprimer_role.php'>";
                echo "<input type='hidden' name='idRole' value='$r->idRole'>";
                echo "<button type='submit' id='rolesuppr'>Supprimer</button>";
                echo "</form>";

                // Formulaire de modification
                echo "<form method='POST' action='modifier_role.php'>";
                echo "<input type='hidden' name='idRole' value='$r->idRole'>";
                echo "<label>Nom du rôle :<input type='text' name='nomRole' id ='nomrolemodif' value='$r->nomRole'></label><br>";
                echo "<label>Détails 
                    :<textarea name='details' id='detailmodif'>$r->details</textarea></label><br>";
                echo "<button type='submit' id='btnmodif'>Modifier</button>";
                echo "</form>";

                echo "</div>";
            }
        ?>

        <fieldset>
            <legend>Nouveau rôle</legend>
            <form method="POST" action="nouveau_role.php" id="ajoutrole">
                <p>
                    <label>Nom du rôle :<input type="text" name="nomRole" id="ajoutnom" value=""></label>
                </p>
                <p>
                    <label>Détails :<textarea name="details" id="ajoutdetail"></textarea></label>
                </p>
                <p>
                    <label>Camp du rôle :<input type="number" name="idCamp" value="1"> 1=village 2=loup 3=solo 4=hybride</label>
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
            background-image: linear-gradient(#1a1a2e,#362f41);
            background-color: #1a1a2e;
            border-color: #ffffff;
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
            position: static;
            z-index: 1;
        }

        #btnrole {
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
                    position: static;
                    z-index: 1;
        }

        .moon {
            width: 150px;
            height: 150px;
            background-color: #f0f0f0;
            border-radius: 50%;
            box-shadow: 0 0 20px 5px #f0f0f0;
            margin-top: 50%;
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

        rolesuppr {
            margin-left: 50%;
            margin-top: 0.5%;
        }

        #nomrolemodif {
            margin-left: 5%;
        }

        #detailmodif {
            margin-left: 8%;
            margin-top: 1%;
        }

        #btnmodif {
            margin-left: 50%;
            margin-top: 0.5%;
        }
        
        #ajoutrole{
            margin-left: 5%;
        }

        #ajoutdetail{
            margin-left: 8%;
            margin-top: 1%;
        }
        
        #btnajout{
            margin-left: 50%;
        }

    </style>
</body>
</html>