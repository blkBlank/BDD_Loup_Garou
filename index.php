<?php
	require_once('php/connexion.php');
	$sql='SELECT COUNT(nomJoueur) as "c" FROM joueur';
	$results = $bdd->query($sql);
    $nb_joueur = $results->fetchAll(PDO::FETCH_OBJ);
	$sql2='SELECT * FROM joueur ORDER BY nomJoueur';
    $results2 = $bdd->query($sql2);
    $joueur = $results2->fetchAll(PDO::FETCH_OBJ);
    unset($bdd);
?>

<!DOCTYPE html>
<html>
<head>
	<title>Index</title>
	<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
</head>
<body>

	<h1>Bienvenue cher Joueur</h1>
	<fieldset id="f1">

		<fieldset>
			<legend class="txt">Connexion</legend>
			<p class="txt">
				Qui êtes-vous ?
			</p>
			<form action="jouer.php" method="post">
		        <p>
				<label class="txt">Entrez votre pseudo :<input type="text" name="nomJoueur" value="" required minlength="1"></label>
				</p>

				<input class="bouton" type="submit">
    		</form>
		</fieldset>

		<fieldset>
			<legend class="txt">Inscription</legend>
				<form method="POST" action="inscription.php">
			
				<p>
				<label class="txt">Entrez votre pseudo :<input type="text" name="nomJoueur" value="" required minlength="1"></label>
				</p>

				<input class="bouton" type="submit">
			</form>
		</fieldset>

		<fieldset>
			<legend class="txt">Renseignement</legend>
				<form method="POST" action="doc.php">
				<input class="bouton" type="submit" value="Aller sur le doc">
			</form>
		</fieldset>

	</fieldset>

	<fieldset id="f2" class="txt">
		<?php
			foreach ($nb_joueur as $n)
				echo "$n->c Joueurs sont inscrit dans la base de donnée";
		?>
		<?php
			foreach ($joueur as $j)
				echo "<li> $j->nomJoueur</li>";
		?>
	</fieldset>

	<style>

		body {
	    background-image: url("https://s2.qwant.com/thumbr/474x256/f/7/fb55e5c90e6bb8c3672ecad5111e9a3d885fa5bc60160d716af52238ad0534/th.jpg?u=https%3A%2F%2Ftse.mm.bing.net%2Fth%3Fid%3DOIP.3Xgnq8kX2ZP3FDLPsemStAHaEA%26pid%3DApi&q=0&b=1&p=0&a=0");
	    background-repeat: no-repeat;
	    background-size: cover;
	    background-attachment: fixed;
	    color: #fff;
			}

		#f1, #f2 {
		    background-color: rgba(175, 175, 175, 0.8);
		    border-radius: 8px;
		    padding: 20px;
		    margin: 20px;
		    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
		}

		#f1 {
		    width: 45%;
		    float: left;
		}

		#f2 {
		    width: 43%;
		    float: right;
		}

		fieldset {
		    border: none;
		    margin-bottom: 20px;
		    padding: 10px;
		}

		legend.txt {
		    font-size: 18px;
		    color: #333;
		    background: #fff;
		    padding: 5px 10px;
		    border-radius: 4px;
		    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
		}

		.txt {
		    font-size: 16px;
		    color: #222;
		    text-align: center;
		}

		h1 {
		    text-align: center;
		    font-style: italic;
		    font-weight: bold;
		    color: white;
		    text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.7);
		    margin-top: 30px;
		}

		.bouton {
		    display: block;
		    margin: 10px auto;
		    padding: 10px 20px;
		    background-color: #333;
		    color: white;
		    border: none;
		    border-radius: 5px;
		    cursor: pointer;
		    font-size: 16px;
		    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.3);
		}

		.bouton:hover {
		    background-color: #555;
		}

		li {
		    list-style: none;
		    padding: 5px 0;
		    color: #222;
		    font-weight: bold;
		}
		
	</style>
</body>
</html>