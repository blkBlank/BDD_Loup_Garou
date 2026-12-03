<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Arrivé sur la documentation du mode de jeu</title>
</head>
<body>
	<h1>Chosissez votre destination !</h1>

	<form method="POST" action="role.php">
		<input type="submit" id="btnr" class="button" value="rôle">
	</form>

	<form method="POST" action="camp.php">
		<input type="submit" id="btnc" class="button" value="camp">
	</form>

	<form method="POST" action="event.php">
		<input type="submit"  id="btne" class="button" value="événement">
	</form>

	<style>

		#btnr {
		    cursor: pointer;
		    width: 70%;
			padding: 10% 5%;
			margin-right: 15%;
			margin-left: 15%;
			color: #ffffff;
			font-size: 200%;
            font-weight: bold;
            text-shadow: 0 0 10px rgba(255, 255, 255, 0.8);
		}
		
		#btnc {
		    cursor: pointer;
		    width: 45%;
			padding: 10% 5%;
			float: left;
			margin-left: 5%;
			color: #ffffff;
			font-size: 200%;
            font-weight: bold;
            text-shadow: 0 0 10px rgba(255, 255, 255, 0.8);
		}

		#btne {
		    cursor: pointer;
		    width: 45%;
			padding: 10% 5%;
			float: right;
			margin-right: 5%;
			color: #ffffff;
			font-size: 200%;
            font-weight: bold;
            text-shadow: 0 0 10px rgba(255, 255, 255, 0.8);
		}

		.button{
			background-color: #2b2b52;
            border: 2px solid dimgray;
            border-radius: 8px;
            box-shadow: 0 0 15px rgba(255, 255, 255, 0.3);
            border-radius: 8px;
            border-color: dimgray;
            border:groove;
		}

		body {
			background-color: #1a1a2e;
			color: #ffffff;
			text-align: center;
			border-color: dimgray;
		}

		h1 {
	        font-size: 2rem;
	        margin-bottom: 20px;
		    text-shadow: 0 0 10px rgba(255, 255, 255, 0.8);
	    }

	</style>
</body>
</html>