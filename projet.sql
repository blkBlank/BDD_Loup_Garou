-- phpMyAdmin SQL Dump
-- version 4.2.7.1
-- http://www.phpmyadmin.net
--
-- Client :  localhost
-- Généré le :  Dim 24 Novembre 2024 à 23:14
-- Version du serveur :  5.6.20-log
-- Version de PHP :  5.4.31

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Base de données :  `projet`
--

-- --------------------------------------------------------

--
-- Structure de la table `appartenir`
--

CREATE TABLE IF NOT EXISTS `appartenir` (
  `idRole` int(11) NOT NULL DEFAULT '0',
  `idCamp` int(11) NOT NULL DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Contenu de la table `appartenir`
--

INSERT INTO `appartenir` (`idRole`, `idCamp`) VALUES
(3, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 2),
(39, 2),
(40, 2),
(41, 2),
(42, 2),
(43, 2),
(44, 2),
(45, 2),
(46, 2),
(47, 2),
(48, 2),
(49, 2),
(50, 2),
(51, 2),
(52, 2),
(53, 3),
(54, 3),
(55, 3),
(56, 3),
(57, 3),
(58, 3),
(59, 3),
(60, 3),
(61, 4),
(62, 5),
(63, 4),
(64, 4),
(65, 4);

-- --------------------------------------------------------

--
-- Structure de la table `camp`
--

CREATE TABLE IF NOT EXISTS `camp` (
`idCamp` int(11) NOT NULL,
  `nomCamp` varchar(11) DEFAULT NULL,
  `conditions` mediumtext NOT NULL
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Contenu de la table `camp`
--

INSERT INTO `camp` (`idCamp`, `nomCamp`, `conditions`) VALUES
(5, 'Couple', 'Pour gagner les joueurs en couple doive gagner ensemble à tout prix et reçoivent l''aide du cupidon pour accomplir cette mission, si l''un des deux joueurs du couple vient à mourir l''autre joueur se suicidera dû à son chagrin d''amour.'),
(1, 'Village', 'Le village gagne lorsque toute les menaces sont éliminées.'),
(2, 'Loup-garou', 'Le camp des loup gagne lorsque seule ceux appartenant à ce camp sont encore en vie'),
(3, 'Solo', 'Les solos doivent gagner seul'),
(4, 'Hybride', 'Les hybrides n''ont pas un camp fixe, ils peuvent soit le choisir, soit il sera définit aléatoirement ou alors un évènement peut changer leur camp');

-- --------------------------------------------------------

--
-- Structure de la table `evenement`
--

CREATE TABLE IF NOT EXISTS `evenement` (
`idEvent` int(11) NOT NULL,
  `nomEvent` varchar(20) DEFAULT NULL,
  `particularite` varchar(9999) DEFAULT NULL
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Contenu de la table `evenement`
--

INSERT INTO `evenement` (`idEvent`, `nomEvent`, `particularite`) VALUES
(1, 'Not All Loup', 'Quand un Loup-Garou (quel qu’il soit) meurt, il apparaît comme "Loup-Garou" dans son message de mort. La composition affichée dans le scoreboard indique uniquement le nombre total de Loups-Garous.');

-- --------------------------------------------------------

--
-- Structure de la table `joueur`
--

CREATE TABLE IF NOT EXISTS `joueur` (
`idJoueur` int(11) NOT NULL,
  `nomJoueur` varchar(20) DEFAULT NULL,
  `idRole` int(11) NOT NULL
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=19 ;

--
-- Contenu de la table `joueur`
--

INSERT INTO `joueur` (`idJoueur`, `nomJoueur`, `idRole`) VALUES
(3, 'LordNner', 3),
(4, 'Blank', 0),
(5, 'Axouloulouille', 0),
(17, 'fredy', 0),
(18, 'fredy2', 0);

-- --------------------------------------------------------

--
-- Structure de la table `role`
--

CREATE TABLE IF NOT EXISTS `role` (
`idRole` int(11) NOT NULL,
  `nomRole` varchar(50) DEFAULT NULL,
  `details` text
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=67 ;

--
-- Contenu de la table `role`
--

INSERT INTO `role` (`idRole`, `nomRole`, `details`) VALUES
(3, 'Voyante', 'Elle possède Night Vision en permanence, 4 blocs d’obsidienne et 4 bibliothèques.\r\n\r\nUne fois par épisode (à partir de l’épisode 3), elle peut connaître le rôle du joueur de son choix via la commande /lg voir [Pseudo]. Si elle espionne un membre du Village, elle perd 3 coeurs permanents (elle en récupère 1 coeur toutes les 10 minutes) et ne peut pas utiliser son pouvoir à l''épisode suivant.\r\n\r\nIl en existe une variante dite “Bavarde” qui annonce le rôle espionné dans le chat.'),
(5, 'Analyste', 'Dès 50 minutes de jeu, il peut observer un joueur via la commande /lg observer [Pseudo] (5 ? par partie, 5min de cooldown) pour savoir s’il possède ou non au moins un des effets suivants : Strength/Resistance/ Weakness/Speed/Invisibility/Absorption. Il peut ensuite analyser le joueur (1x par partie) pour connaître précisément le(s) effet(s) qu’il possède. Le joueur analysé en sera informé et s’il n’est pas membre du Village, il obtiendra le pseudo de l’Analyste.'),
(6, 'Astronome', 'À l''annonce des rôles, il possède la commande /lg telescope ainsi que l''effet Night Vision de manière permanente. \r\n\r\nUne fois par nuit, il peut utiliser sa commande afin de créer une trajectoire infinie entre lui et un joueur aléatoire présent dans la partie (se trouvant à plus de 20 blocs de lui) qui n''appartient pas au camp du Village. \r\n\r\nLa trajectoire entre le joueur et l''Astronome dure 2 minutes et ne s''actualise pas si le joueur se déplace. '),
(7, 'Aubergiste', 'Il possède 3 chambres et il peut héberger des joueurs dans chacune de ces 3 chambres à l''aide d''un clic droit sur un joueur. (ne fonctionne pas 2 fois d''affilée sur le même joueur)\r\n\r\nLe jour suivant, s''il fait un clic droit sur un client, il connaîtra le nombre de joueurs que ce dernier a croisé pendant la nuit. L''Aubergiste obtiendra également un des pseudos de cette liste. Les clients de son Auberge quitteront cette dernière au bout d''une nuit.\r\n\r\nSi un client tue un autre joueur, l''Aubergiste sera instantanément mis au courant et tous ses clients seront expulsés. Les chambres resteront utilisables. De plus, lorsqu''un de ses clients vient à mourir, il obtiendra le rôle de son tueur et il perdra une chambre définitivement.\r\n\r\nSon Aura est Lumineuse mais deviendra Obscure si l''un de ses clients meurt ou tue un autre joueur.'),
(8, 'Conteuse', 'Elle dispose de 2 bibliothèques. À partir de l’épisode 3, elle reçoit à chaque fin d’épisode une liste de joueurs ayant agi pendant l’épisode écoulé.\r\n\r\nPour plus de détails sur la liste des actions racontables, voir Actions racontables.'),
(9, 'Détective', 'Une fois par épisode (à partir de l’épisode 3), il peut enquêter sur deux joueurs grâce à la commande /lg enqueter [Pseudo] [Pseudo]. \r\n\r\nIl reçoit alors un message indiquant s''ils appartiennent au même “camp” ou non (les 3 “camps” étant Loups-Garous/Village/Autres). Il ne peut pas se désigner, ni enquêter 2 fois sur la même personne.'),
(10, 'Druide', 'Une fois par épisode, il peut connaître le nombre d''auras obscures présentes dans un rayon de 50 blocs autour de lui lorsqu''il mange une pomme en or en étant accroupi. '),
(11, 'Espion', 'À partir de l''épisode 3, il peut espionner un joueur grâce à la commande /lg espionner [Pseudo] pendant 10 minutes. Ceci lui permettra de savoir si ce même joueur réalise une action racontable.\r\nIl ne peut pas espionner deux fois le même joueur dans la partie et doit attendre 10 minutes après avoir terminé d''espionner un joueur avant de pouvoir à nouveau utiliser son pouvoir.'),
(12, 'Jumeaux', 'A 50 minutes de jeu, le Jumeau obtient l''identité de son Jumeau.\r\n\r\nAu milieu de l’épisode, s’ils sont à + de 100 blocs l’un de l’autre, ils reçoivent aléatoirement la liste des joueurs à moins de 50 blocs de l’autre Jumeau OU le rôle d’un des joueurs de cette liste. \r\n\r\nSi l’un des deux mange une Golden Apple à + de 50 blocs de l’autre, l’Absorption est partagée. \r\nLorsqu''un des Jumeaux meurt, l''autre obtient 5 minutes de Strength 0,5 et Speed 0,5.'),
(13, 'Montreur d''Ours', 'Au début de chaque épisode, il pousse un grognement dans le chat pour chaque Loup-Garou qui se trouve dans un rayon de 50 blocs autour de lui.'),
(14, 'Oracle', 'Elle possède Night Vision en permanence. \r\n\r\nToutes les 10 minutes (à partir de 50 minutes), elle peut connaître l’aura du joueur de son choix via la commande /lg aura [Pseudo] : lumineuse, neutre ou obscure. Pour plus de détails sur le concept d’Aura, voir Aura.'),
(15, 'Prêtresse', 'Elle dispose de 4 blocs d’obsidienne.\r\n\r\nElle peut espionner les joueurs à proximité (- de 10 blocs) grâce à la commande /lg consulter [Pseudo], mais elle perd 2 coeurs permanents. Si le joueur est un Loup-Garou, elle obtient son rôle, sinon elle n’obtient aucun détail. \r\n\r\nLorsqu’un Loup-Garou qu’elle avait observé meurt, elle regagne 1 coeur permanent. \r\nDe plus, quand elle est présente dans la partie, le rôle dans les messages de mort peut être masqué pour certains joueurs.'),
(16, 'Renard', 'Il possède l''effet Speed 0.5 de nuit.\r\n\r\n3 fois dans la partie et uniquement la nuit (1 fois par nuit maximum), il peut, via la commande /lg flairer [Pseudo], flairer un joueur. Cette action démarrera un processus :\r\n\r\n- Une barre s''ouvrira au-dessus de la barre d''inventaire. Celle-ci doit être remplie à 100% pour terminer le processus.\r\n- Afin de remplir cette barre, le Renard doit rester à moins de 15 blocs du joueur ciblé (plus il est proche, plus la barre augmente rapidement)\r\n- Il peut suivre le joueur flairé via une traînée de particules que ce dernier laissera derrière lui.\r\n\r\nA la fin du processus, le Renard connaîtra l''information et le joueur flairé en sera informé 2 minutes après s''il ne fait pas partie du Village.\r\n» Si le joueur fait partie du camp des Loups-Garous, cela affichera au Renard "Loup-Garou".\r\n» Si le joueur est un membre du Village ou est un rôle solitaire, cela affichera au Renard que le joueur fait partie du Village.'),
(17, 'Vaudouiste', 'Il peut, à l''aide de la commande /lg vaudou [Pseudo], créer une poupée vaudou d''un joueur dont il a été à moins de 20 blocs pendant 5 minutes. (maximum 3 poupées à la fois)\r\n\r\nLes poupées durent 15 minutes et durant ce temps, le Vaudouiste reçoit un message dès que le joueur dont il a créé la poupée prend des dégâts (PvP ou PvE).\r\n\r\nQuand un joueur dont il a créé la poupée meurt, il peut sacrifier 2? permanents pour connaître le rôle du tueur.'),
(18, 'Vieux Sage', 'Il dispose de 3 compteurs (1 pour chaque type d''Aura) : pour chaque seconde passée à moins de 15 blocs d''un joueur, le compteur correspondant à l''Aura de ce joueur augmente d''un point. \r\n\r\nA la fin de chaque épisode (à partir de l''épisode 3), il reçoit un message avec le nombre de points de chaque compteur et les compteurs sont remis à zéro.'),
(19, 'Voyante', 'Elle possède Night Vision en permanence, 4 blocs d’obsidienne et 4 bibliothèques.\r\n\r\nUne fois par épisode (à partir de l’épisode 3), elle peut connaître le rôle du joueur de son choix via la commande /lg voir [Pseudo]. Si elle espionne un membre du Village, elle perd 3 coeurs permanents (elle en récupère 1 coeur toutes les 10 minutes) et ne peut pas utiliser son pouvoir à l''épisode suivant.\r\n\r\nIl en existe une variante dite “Bavarde” qui annonce le rôle espionné dans le chat.'),
(20, 'Ancien', 'Il dispose de l’effet Resistance 10% en permanence.\r\n\r\nS''il est tué par un Loup-Garou, il ressuscitera (seulement la première fois) et perdra sa Resistance.\r\n\r\nS''il meurt par un joueur du Village, son tueur perdra son pouvoir et la moitié de sa vie.'),
(21, 'Bienfaiteur', 'Il possède 2 livres Protection II. \r\n\r\n3 fois dans la partie, il peut donner au joueur de son choix (excepté lui-même) 1 coeur permanent via la commande /lg conferer [Pseudo] avec un délai de 3 minutes après l''exécution de la commande.\r\nUne fois ce pouvoir entièrement consommé, il obtient un effet Regeneration lent (1 coeur toutes les 1 minutes).'),
(22, 'Bouc Émissaire ', 'Si le vote résulte d''une égalité entre 2 joueurs, le Bouc Émissaire a la capacité, 30 secondes avant la révélation des votes, de trancher le vote entre les 2 joueurs via un message cliquable dans le chat.\r\n\r\nDans le cas contraire, s''il n''y a aucune égalité, il reçoit 1 pomme en or ainsi que le nom d''un rôle que n''est pas le joueur désigné. (Exemple : Le joueur désigné par le vote n''est pas Petite Fille)'),
(23, 'Chasseur', 'Il dispose d’un livre Power IV et de 64 flèches.\r\n\r\nContre les Loups uniquement, il dispose d’un effet de Strength 0.5. Cet effet augmente de 0.1 à chaque fois qu’il tue un membre du camp des Loups (jusqu’à Strength I). \r\n\r\nS’il est tué par un Loup, celui-ci n’obtient pas les effets de Speed et d’Absorption qu’il doit obtenir. \r\n\r\nÀ sa mort, il peut tirer sur un joueur (autre que son tueur) pour lui faire perdre 6 coeurs grâce à la commande /lg tirer [Pseudo].'),
(24, 'Citoyen', '3 fois dans partie, il peut visualiser les votes de chacun des joueurs avant le résultat de ces derniers via un message cliquable dans le chat qui apparaîtra 30 secondes avant la révélation.\r\n\r\nAprès la consultation des votes et une fois dans la partie, le Citoyen peut détourner le vote vers un joueur de son choix via la commande /lg detourner [Pseudo].\r\nCette action n''est disponible que pendant les 30 secondes qui précèdent la révélation des votes.\r\n\r\nLorsque la composition est cachée, il reçoit à chaque épisode une liste de 3 rôles dans laquelle se trouve un rôle présent dans la partie.'),
(25, 'Corbeau', 'Le vote du Corbeau compte double.\r\nIl a également la capacité de voter pour n''importe quel joueur, peu importe s''il l''a croisé dans la partie ou non.\r\n\r\nLorsque le joueur désigné par les votes est celui que le Corbeau a voté, une ligne de particules le reliant au joueur voté apparait alors pendant 5 secondes. Le Corbeau obtient également Speed 0.5 ainsi que Strength 0.5 pendant 1 minute.'),
(26, 'Ermite', 'Ses pouvoirs évoluent selon le nombre de joueurs présents à moins de 20 blocs de lui (y compris lui-même). \r\n\r\nÀ 5 joueurs ou plus, il a Weakness. \r\nÀ 4 joueurs ou moins, il a Strength s''il fait jour, Resistance s''il fait nuit. \r\nS''il est seul, il a également 10% de Speed. \r\n\r\nL''Ermite ne peut pas voter et ne produit aucun message lors de sa mort. De ce fait, il ne peut ni être ressuscité par la Sorcière, ni infecté par l''Infect Père des Loups.'),
(27, 'Garde', 'Il dispose d''une potion jetable de Resistance I (1 minute). \r\n\r\nIl peut protéger des joueurs pendant 10 minutes une seule fois dans la partie grâce à la commande /lg garder [Pseudo].\r\n\r\nSi le joueur protégé est tué par un Loup-Garou, il ressuscitera et le Garde perdra alors son pouvoir. Il ne peut pas se protéger lui-même, ni protéger un joueur qu''il a déjà protégé dans la partie.'),
(28, 'Idiot du Village', 'Lorsqu’il se fait tuer par un joueur qui n’appartient pas au camp des Loups, il est ressuscité avec une barre de vie réduite de 2 coeurs. Tous les joueurs sont informés que ce joueur est IDV.'),
(29, 'Interprète', 'Il dispose d’une liste de 3 rôles du Village (1 rôle à infos majeur, 1 rôle “autre” et 1 rôle soit “autre” soit à infos mineur) qui ne font pas partie de la composition. \r\n\r\nA la fin de chaque épisode, il peut choisir d’activer un de ces rôles via un message cliquable. \r\nS’il le fait, il incarnera le rôle pendant tout l’épisode suivant, disposera des pouvoirs/effets du rôle, et sera perçu comme étant ce rôle. Chaque rôle ne peut être interprété qu’une fois.'),
(30, 'Lapin', 'Il possède l''effet Weakness I la nuit et obtiendra un certain pourcentage de vitesse en fonction de la vie qu''il a :\r\n- 3 coeurs ou + : il possèdera 10% de vitesse supplémentaire\r\n- Moins de 3 coeurs : il possèdera 20% de vitesse supplémentaire'),
(31, 'Mire', 'Lorsqu''il mange une pomme en or, il obtient le pseudo du joueur qui possède la vie la plus basse de la partie ainsi que sa vie actuelle (en %).\r\n\r\nQuand un joueur se trouvant à moins de 60 blocs de lui passe en dessous de 3 coeurs, le Mire reçoit un message l''avertissant que quelqu''un proche de lui est sur le point de mourir.\r\n\r\nLorsque le Mire tombe en dessous de 3 coeurs, il obtient 1 coeur d''Absorption.'),
(32, 'Petite Fille', 'Elle peut obtenir Invisibility et Weakness I en retirant son armure 1 fois par nuit.\r\n\r\nElle peut alors voir des particules générées par le Loup-Garou Perfide et le Feu Follet. L''effet dure 5 minutes et est arrêté si le joueur remet une partie de son armure.\r\n\r\nElle possède Night Vision en permanence ainsi que 5 TNT. Elle a la possibilité de voir le chat des Loups-Garous, au maximum une nuit par épisode (au choix).'),
(33, 'Salvateur', 'Il dispose de 2 potions splash d’Instant Health.\r\n\r\nUne fois par épisode, il peut donner NoFall & Resistance I (20 min) au joueur de son choix via la commande /lg proteger [Pseudo] (y compris lui-même), mais pas 2 fois d’affilée au même joueur.'),
(34, 'Serviteur', 'Il reçoit un maître choisi aléatoirement à chaque début d''épisode, à partir de l''épisode 3. Lorsqu''il se trouve dans un rayon de 25 blocs de lui, il obtient Strength 0.5. \r\n\r\nSi le maître vient à tuer le Serviteur, ce dernier ressuscitera mais son maître sera fixé pour le reste de la partie et il obtiendra l''effet Weakness I quand il se trouve dans un rayon de 25 blocs de lui.\r\n\r\nLes maîtres ne possèdent pas l''information qu''ils sont maîtres.'),
(35, 'Simple Villageois', 'Il ne possède aucun pouvoir.'),
(36, 'Soeurs', 'Chacune connaît l''identité de l''autre dès la moitié de l''épisode 3. \r\n\r\nLorsqu''une des Soeurs meurt, l''autre peut choisir de voir le pseudo ou le rôle du joueur qui l''a tuée. Elles disposent également de l’effet Resistance I lorsqu’elles sont à moins de 20 blocs l’une de l’autre.'),
(37, 'Sorcière', 'Elle dispose de 4 potions splash (1 Instant Health, 1 Regeneration, 2 Instant Damage). \r\n\r\nUne fois dans la partie, elle peut ressusciter un joueur mort via un message cliquable qui apparaît entre 6 et 12 secondes après la mort du joueur. Elle ne peut pas utiliser ce pouvoir sur elle-même.'),
(38, 'Loup-Garou', 'Il a Strength I la nuit et Night Vision en permanence. \r\n\r\nLorsqu’il fait un kill, il gagne Speed et 2 coeurs d’absorption pendant 1 minute.'),
(39, 'Infect Père des Loups', 'Il a Strength I la nuit et Night Vision en permanence. Il dispose de 2 potions splash d’Instant Health.\r\nUne fois dans la partie, il peut ressusciter un joueur mort de la main d''un Loup-Garou, et le faire passer dans le camp des Loups via un message cliquable qui apparaît entre 0 et 6 secondes après la mort du joueur. L''infecté conserve alors ses pouvoirs.\r\n\r\nLorsqu’il fait un kill, il gagne Speed et 2 coeurs d’absorption pendant 1 minute.'),
(40, 'Loup-Garou Amnésique', 'Il a Strength I la nuit et Night Vision en permanence.\r\n\r\nIl ne figure pas dans la liste des Loups, jusqu’à un moment aléatoire entre 70 et 90 min.\r\n\r\nAu départ, sa liste ne contient que son propre pseudo. Cependant, il peut la remplir progressivement en s’approchant à moins de 10 blocs de chacun des Loups. \r\n\r\nLorsqu’il fait un kill, il gagne Speed et 2 coeurs d’absorption pendant 1 minute.'),
(41, 'Loup-Garou Craintif', 'Ses pouvoirs évoluent selon le nombre de Loups-Garous présents à moins de 20 blocs de lui (y compris lui-même).\r\n\r\nÀ 4 Loups-Garous ou plus, il a Weakness.\r\nÀ 2 Loups-Garous ou moins, il a Resistance s''il fait jour, Strength s''il fait nuit.\r\nS''il est seul, il a également 10% de Speed. Il a toujours Night Vision.\r\n\r\nLe Loup-Garou Craintif ne peut pas voter et ne produit aucun message lors de sa mort. De ce fait, il ne peut ni être ressuscité par la Sorcière, ni infecté par l''Infect Père des Loups.'),
(42, 'Loup-Garou Feutré', 'Il a Strength I la nuit et Night Vision en permanence.\r\n\r\nIl reçoit un rôle d''affichage aléatoire (parmi les rôles encore présents qui ne sont pas des Loups-Garous) au milieu de chaque épisode. Les rôles à infos ne verront que ce rôle d''affichage.\r\nL''Exposed affichera également ce rôle de facade.\r\n\r\nLorsqu’il fait un kill, il gagne Speed et 2 coeurs d’absorption pendant 1 minute.'),
(43, 'Loup-Garou Grimeur', 'Il a Strength I la nuit et Night Vision en permanence.\r\n\r\nLe premier joueur qu''il tue sera annoncé "Loup-Garou" dans le message de mort.\r\nLe Loup-Garou Grimeur sera alors le seul à avoir connaissance du véritable rôle du joueur.\r\n\r\nLorsqu’il fait un kill, il gagne Speed et 2 coeurs d’absorption pendant 1 minute.'),
(44, 'Loup-Garou Hurleur ', 'Il a Strength I la nuit et Night Vision en permanence.\r\n\r\nAu début de chaque nuit, si 5 joueurs ou plus se trouvent dans un rayon de 80 blocs de lui, il pousse un hurlement que tous les joueurs entendront. \r\n\r\nEn fonction du nombre de joueurs n''appartenant pas au camp des Loups-Garous présents dans ce rayon, le Loup-Garou Hurleur obtiendra un certain nombre de coeurs supplémentaires pour les 5 prochaines minutes : \r\n- Si on y trouve entre 2 et 3 joueurs, il obtiendra 1 coeur supplémentaire \r\n- Si on y trouve entre 4 et 5 joueurs, il obtiendra 2 coeurs supplémentaires \r\n- Si on y trouve 6 joueurs ou plus, il obtiendra 3 coeurs supplémentaires'),
(45, 'Loup-Garou Mystique', 'Il a Strength I la nuit et Night Vision en permanence.\r\nLorsqu’un joueur du camp des Loups-Garous meurt, le Loup-Garou Mystique reçoit un message contenant le pseudo + le rôle d’un joueur d’un autre camp.\r\n\r\nLorsqu’il fait un kill, il gagne Speed et 2 coeurs d’absorption pendant 1 minute.'),
(46, 'Loup-Garou Perfide', 'Il a Night Vision en permanence. \r\nIl peut obtenir Invisibility en retirant son armure 1 fois par nuit. Il peut alors voir des particules générées par la Petite Fille et le Feu Follet. L''effet dure 5 minutes et est arrêté si le joueur remet une partie de son armure.\r\n\r\nLorsqu’il fait un kill, il gagne Speed et 2 coeurs d’absorption pendant 1 minute.'),
(47, 'Loup-Garou Sanguinaire ', 'Il a Strength I la nuit et Night Vision en permanence.\r\n\r\nÀ partir de l''épisode 3, il a la possibilité de traquer un joueur grâce à la commande /lg traquer. Une ligne de particules le reliant au joueur traqué apparaîtra au sol pendant 2 minutes. S''il reste sur la ligne tracée au sol, il gagnera 15% de Speed.\r\n\r\nPour pouvoir réutiliser son pouvoir, le Loup-Garou Sanguinaire doit attendre que le joueur soit mort ainsi qu''attendre 15 minutes. Les deux conditions doivent être remplies pour pouvoir réutiliser cette capacité.'),
(48, 'Loup-Garou Ténébreux ', 'Il a Strength I la nuit et Night Vision en permanence.\r\n\r\nUne fois dans la partie, il peut aveugler tous les joueurs n''appartenant pas au camp des Loups-Garous et présents dans un rayon de 100 blocs autour de lui en leur infligeant l''effet Blindness I pendant 15 secondes grâce à la commande /lg aveugler.\r\nLes joueurs affectés par son pouvoir voient l''effet disparaitre une fois qu''ils prennent un coup  PvP au corps-à-corps. \r\nAprès avoir utilisé son pouvoir, son aura devient obscure. '),
(49, 'Loup-Garou Vengeur ', 'Il a Strength I la nuit et Night Vision en permanence.\r\n\r\nCelui-ci commence la partie avec 7 coeurs permanents. Cependant, il gagnera 1 coeur permanent à chaque fois qu''un Loup-Garou qu''il a croisé durant la partie meurt. \r\nLe Loup-Garou Vengeur peut atteindre ainsi 12 coeurs avant que la vie gagnée ne passe à 0,5 coeur à chaque mort d''un Loup-Garou croisé. \r\nSon aura devient obscure une fois qu''il a dépassé les 10 coeurs.'),
(50, 'Vilain Petit Loup', 'Il a Strength 0,5 et Speed 0,5 la nuit, ainsi que Night Vision en permanence.\r\nLorsqu’il fait un kill, il gagne 2 coeurs d’absorption pendant 1 minute.'),
(51, 'Grand Méchant Loup', 'Il a Strength I et Night Vision en permanence. \r\n\r\nDès qu’un Loup-Garou meurt, il perd sa Strength le jour et ne garde cet avantage que la nuit.  Lorsqu’il fait un kill, il gagne Speed et 2 coeurs d’absorption pendant 1 minute.'),
(52, 'Loup-Garou Blanc', 'Il a Strength I la nuit et Night Vision en permanence. Il dispose de 15 coeurs de vie.\r\nIl fait partie du camp des Loups-Garous, connait la liste et peut parler dans le chat des LG, mais son but réel est de gagner seul.\r\nLorsqu’il fait un kill, il gagne Speed et 2 coeurs d’absorption pendant 1 minute.'),
(53, 'Ange', 'Il doit choisir sa variante. Il obtient alors une cible aléatoire, connaît son nom et son rôle :\r\n\r\n• S’il choisit Déchu, il commence avec 12 coeurs de vie et passe à 15 coeurs en tuant cette cible ou en contribuant à sa mort (1 coup d’épée ou 1 flèche minimum dans la minute précédant la mort).\r\n\r\n• S’il choisit Gardien, il commence avec 15 coeurs et il doit protéger sa cible et peut gagner avec elle. Si cette cible meurt, il repasse à 12 coeurs et obtient Weakness I indéfiniment. Une fois dans la partie, il peut lui donner Regeneration I pendant 1 minute via la commande /lg regen si la cible passe en dessous de 4 coeurs.\r\n\r\nIl possède la capacité de pouvoir fabriquer une épée en diamant avec l''enchantement Sharpness IV.'),
(54, 'Assassin', 'Il dispose de Strength I le jour, ainsi que de 3 livres : Protection III, Sharpness III et Power III. \r\nIl est par ailleurs le seul à pouvoir appliquer l''enchantement Protection III sur une pièce en diamant.\r\n\r\nIl possède la capacité de pouvoir fabriquer une épée en diamant avec l''enchantement Sharpness IV.\r\n\r\nLorsqu’il fait un kill, il gagne Speed et 2 coeurs d’absorption pendant 1 minute.'),
(55, 'Feu Follet', 'Il dispose de l''effet Invisibility ainsi que 3 coeurs d''Absorption lorsqu''il retire son armure complète.\r\nL''effet dure alors 5 minutes et est arrêté s''il remet une partie de son armure.\r\n\r\nSous forme invisible, il laisse des particules visibles par le Loup-Garou Perfide ainsi que la Petite Fille lorsque ces derniers sont invisibles. Cependant, il peut également voir les particules générées par ces deux rôles.\r\n\r\nGrâce à la commande /lg folie utilisable une fois toutes les 10 minutes, il peut activer sa Folie Incendiaire durant 1 minute, ce qui lui donnera l''effet Speed I et lui permettra de mettre en feu les joueurs qu''il tape. \r\n\r\nA chaque début de nuit, il obtient le rôle d''un des joueurs situés à moins de 50 blocs de lui.\r\n\r\nA l''aide d''un clic droit sur sa plume utilisable une fois toutes les 10 minutes, il peut se téléporter à 50 blocs dans la direction dans laquelle il regarde.\r\n\r\nIl possède la capacité de pouvoir fabriquer une épée en diamant avec l''enchantement Sharpness IV.'),
(56, 'Imitateur', 'Il peut voler un rôle en tuant un joueur (seulement son premier joueur tué). \r\nIl obtient les pouvoirs, commandes et effets du joueur qu’il a volé, mais il doit gagner seul. Avant son premier kill, il possède Strength I, mais seulement jusqu’au milieu de l’épisode 6.\r\n\r\nIl possède la capacité de pouvoir fabriquer une épée en diamant avec l''enchantement Sharpness IV.'),
(57, 'Joueur de Flûte', 'Il charme les joueurs à - de 20 blocs (1%/6 sec) quand il a une Flûte sur lui. Ce charme augmente de 10% en frappant un joueur (1 fois par joueur). \r\n\r\nIl dispose de bonus en fonction de paliers correspondant au nombre de joueurs charmés dans la partie :\r\n- 3 joueurs : +2 coeurs permanent\r\n- 6 joueurs : Strength 0.5 \r\n- 9 joueurs : Strength I et Speed 0.5 \r\n- 12 joueurs : +1 coeurs permanent et Speed I\r\n- Tous les joueurs en vie (minimum 6 au total) : Résistance I\r\n\r\n\r\nIl peut fabriquer des Flûtes et en donner à des joueurs via un clic droit. Ces joueurs charmeront alors les autres joueurs à leur insu tant qu’ils auront la Flûte dans leur inventaire.\r\n\r\nIl possède la capacité de pouvoir fabriquer une épée en diamant avec l''enchantement Sharpness IV.'),
(58, 'Nécromancien', 'Il marque tous les joueurs qu''il frappe pendant 2 minutes. Dès qu''un joueur marqué meurt, il perd son pouvoir de marquage, toutes les marques disparaissent et le joueur mort ressuscite en tant que mort-vivant.\r\n\r\nÀ partir de ce moment, il lui vole des cœurs permanents (7 au maximum) suivant la distance qui le sépare de lui. Pour ce faire, il possède un compteur invisible de 600 points qui augmente de la façon suivante : \r\n\r\n   > 100 blocs : 0 pts/sec\r\n   < 100 blocs : 1 pt/sec (10 min/ coeur)\r\n   < 75 blocs : 1.5 pts/sec (6min40s/ coeur)\r\n   < 45 blocs : 2 pts/sec (5 min/ coeur)\r\n   < 15 blocs : 3 pts/sec (3min20s/ coeur)\r\n\r\nUne fois que le compteur atteint 600 points, il vole 1 coeur et le compteur reprend à 0.\r\n\r\nQuand un mort-vivant est tué par un autre joueur, ce dernier devient mort-vivant à son tour et le vol de vie reprend sur lui.'),
(59, 'Rival', 'Vous disposez d''une boussole pointant vers le Cupidon. (s''il est présent dans la partie)\r\n\r\nUne fois toutes les 15 minutes, il peut analyser 3 joueurs et savoir combien d''entre eux font partie du Couple grâce à la commande /lg analyser [Pseudo1] [Pseudo2] [Pseudo3].\r\n\r\nAinsi, s''il connaît les 2 joueurs du Couple, il peut faire la commande /lg deviner [Pseudo1] [Pseudo2] toutes les 30 minutes. Celle-ci lui permettra de prendre 30% de dégâts en moins face aux membres du Couple.\r\nDe plus, sa boussole pointera vers les membres du Couple. (Clic gauche : Changer de cible | Clic droit : Rafraichir la boussole)\r\n\r\nLorsqu''il tue un des membres du Couple, l''autre membre sera forcé de gagner seul et il obtiendra alors un bonus au choix parmi les suivants : 25 pommes en or, Speed II, Strength I ou Regeneration I.\r\n\r\nEnfin, si le Couple meurt sans qu''il ait eu le kill sur un des deux membres, il perdra 5 coeurs permanents tout en restant seul.\r\n\r\nIl possède la capacité de pouvoir fabriquer une épée en diamant avec l''enchantement Sharpness IV.'),
(60, 'Voyou', 'Peut masquer le nametag d’un joueur pendant 10min via la commande /lg masquer [Pseudo], pas 2x de suite le même joueur. \r\n\r\nQuand il tue un joueur, 10% de chance que "Le Voyou a tué..." s’affiche. Ce % augmente de 10% à chaque fois qu''il est à - de 25 blocs d''un cadavre au moment où le stuff drop, auquel cas il obtient directement la moitié des pommes d''or du joueur mort. \r\n\r\nIl gagne 1 coeurs permanent s''il tue un joueur qui avait déjà fait un kill. Il obtient Resistance X% en fonction du timing de son 1er kill (<70min : 25% / <90min : 20% / <110min : 15% / sinon : 10%).\r\n\r\nIl possède la capacité de pouvoir fabriquer une épée en diamant avec l''enchantement Sharpness IV.'),
(61, 'Chien-Loup', 'Pour déterminer l’avenir de sa partie, il doit choisir son rôle entre Chien et Loup via un message cliquable à l''annonce des rôles.\r\n\r\n• S’il choisit le Chien, il doit gagner avec le Village. Il a Strength I la nuit, est considéré comme un Loup-Garou par les rôles à infos et apparaît dans la liste des LG.\r\n\r\n• S’il choisit le Loup, il doit gagner avec les Loups. Il n’a pas Strength la nuit, ne figure pas dans la liste mais est vu comme un Simple Villageois par les rôles à infos.'),
(62, 'Cupidon', 'Lorsque le couple n’est pas aléatoire, il choisit les deux joueurs en couple via la commande /lg couple [Pseudo1] [Pseudo2] ; sinon, il connaît simplement leurs pseudos. \r\n\r\nIl doit en priorité gagner avec son couple, mais si celui-ci vient à mourir, il peut gagner avec le Village. Il dispose de 3 fils, 64 flèches et d’un livre Punch I.'),
(63, 'Enfant Sauvage', 'Il choisit un modèle au début de la partie grâce à la commande /lg choisir [Pseudo]. Tant que ce joueur est en vie, l’Enfant Sauvage doit gagner avec le Village. En revanche, lorsque son modèle meurt, l’Enfant Sauvage rejoint le camp des Loups-Garous.'),
(64, 'Trublion', 'Il fait partie du Village ou bien doit gagner seul (déterminé aléatoirement). \r\n\r\nIl peut échanger les rôles de 2 joueurs à un moment aléatoire entre 25 et 40 minutes de jeu via la commande /lg switch [Pseudo1] [Pseudo2]. Il peut disperser les autres joueurs sur la map avec la commande /lg tpall, une fois dans la partie ; s’il ne le fait pas, la dispersion aura lieu à sa mort. \r\n\r\nS’il est solo, il connaît les 2 rôles échangés et peut également re-téléporter un joueur spécifique 2 fois grâce à la commande /lg tp [Pseudo].'),
(65, 'Voleur', 'Il peut voler le rôle du premier joueur qu’il tue. Il rejoint alors le camp de sa victime et vole également les pouvoirs, commandes et effets de ce joueur. \r\n\r\nS’il tue un joueur en couple, il remplace ce joueur dans le couple et doit alors gagner avec son amoureux. \r\n\r\nIl possède l’effet Resistance I jusqu’à son premier kill.');

--
-- Index pour les tables exportées
--

--
-- Index pour la table `appartenir`
--
ALTER TABLE `appartenir`
 ADD PRIMARY KEY (`idRole`,`idCamp`), ADD KEY `idCamp` (`idCamp`);

--
-- Index pour la table `camp`
--
ALTER TABLE `camp`
 ADD PRIMARY KEY (`idCamp`);

--
-- Index pour la table `evenement`
--
ALTER TABLE `evenement`
 ADD PRIMARY KEY (`idEvent`);

--
-- Index pour la table `joueur`
--
ALTER TABLE `joueur`
 ADD PRIMARY KEY (`idJoueur`), ADD KEY `idRole` (`idRole`);

--
-- Index pour la table `role`
--
ALTER TABLE `role`
 ADD PRIMARY KEY (`idRole`);

--
-- AUTO_INCREMENT pour les tables exportées
--

--
-- AUTO_INCREMENT pour la table `camp`
--
ALTER TABLE `camp`
MODIFY `idCamp` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=6;
--
-- AUTO_INCREMENT pour la table `evenement`
--
ALTER TABLE `evenement`
MODIFY `idEvent` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT pour la table `joueur`
--
ALTER TABLE `joueur`
MODIFY `idJoueur` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=19;
--
-- AUTO_INCREMENT pour la table `role`
--
ALTER TABLE `role`
MODIFY `idRole` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=67;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
