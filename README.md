# ProjetDB_Camille_Ragot-Gomez_Margaux_Griffoul_Justine_Riffaud

Équipe : Camille Ragot-Gomez, Margaux Griffoul, Justine Riffaud <br> 
Sujet : Sujet n°1 — CTF (Capture The Flag)<br> <br>

# Partie 1
<img width="2403" height="2017" alt="projet" src="https://github.com/user-attachments/assets/87cb0be9-90d1-451c-920c-f99ffaa06d73" /> 


<br> <br>
Justification des choix de modélisation :
<br>
- Utiliser deux entités distinctes Joueur et Organisateur plutôt qu'une seule entité Participant avec un attribut rôle permet de relier chaque rôle uniquement aux associations qui le concernent : seuls les joueurs appartiennent à une équipe et soumettent des flags, seuls les organisateurs créent des événements et conçoivent des épreuves. Cependant le problème est que le joueur et l'organisateur pourrait avoir la même adresse mail ou le même pseudo.
<br>
- Utiliser une association appartenir portant date_adhesion plutôt que des attributs dans Joueur ou dans Equipe permet de conserver la date d'arrivée de chaque joueur dans son équipe.
<br>
-Placer date_disqualification et motif_disqualification dans l'association participer (avec date_inscription) plutôt que dans une entité séparée permet de rattacher la sanction directement à la participation d'une équipe à un événement donné. On ne peut ainsi disqualifier qu'une équipe qui est vraiment inscrite, tout en conservant la trace de son inscription. De plus, les deux attributs de disqualification sont facultatifs.
<br>
-Placer score et classement dans l'association participer plutôt que dans Equipe ou dans Evenement permet d'avoir une valeur par couple c'est à dire un le score d'une équipe sur un événement : une même équipe n'a pas le même score ni le même rang d'un événement à l'autre, et un événement accueille plusieurs équipes.
<br>
-Utiliser une entité Soumission avec son propre identifiant (id_soumission) plutôt qu'une association entre Joueur et Epreuve avec attributs permet d'enregistrer plusieurs tentatives successives d'un joueur sur une même épreuve : une association n'autoriserait qu'une seule occurrence par couple (joueur, épreuve) et ferait perdre l'historique. La soumission est reliée au joueur (soumettre) et à l'épreuve (tenter) et porte date_et_heure, flag_propose et resultat.
<br>
-Le mot de passe et le flag d'une épreuve ne sont jamais stockés en clair : on conserve leur empreinte hachée dans une chaîne de taille fixe.
<br>
- Utiliser un attribut capitaine dans Equipe plutôt qu'une association supplémentaire entre Joueur et Equipe permet de garder un modèle simple : une équipe a une seule valeur de capitaine, donc exactement un capitaine. Cependant, le MCD ne garantit pas que le capitaine est un joueur existant ni qu'il est membre de son équipe.
<br>
- Utiliser une entité ‘domaine’ relié à ‘épreuve’ (‘posséder’) plutôt qu'un attribut texte dans ‘épreuve’ : représenter le domaine par une entité dédiée (‘nom domaine’) plutôt que par un simple champ dans ‘épreuve’ permet de centraliser les domaines de cybersécurité, d'éviter les doublons ou faute de frappe et de faciliter le regroupement des épreuves.
<br>
-Utiliser une entité Indice reliée à Epreuve (avoir, cardinalité (1,1) côté Indice) et une association debloquer entre Equipe et Indice plutôt qu'un attribut dans Epreuve permet d'avoir de 0 à plusieurs indices par épreuve, et de conserver pour chaque équipe la date de déblocage (date_deblocage). L'association est de type (0,n)–(0,n) puisque un indice peut être débloqué par plusieurs équipes, et une équipe peut en débloquer plusieurs.
<br> <br>
Respect de la Troisième Forme Normale (3FN): <br>
- 1FN : chaque entité possède un identifiant (souligné sur le schéma) et ces attributs sont atomiques.<br>
- 2FN : les attributs non-clés dépendent de la clé de leur entité, et les attributs propres aux liens (‘date adhésion’, ‘date inscription’, ‘date disqualification’, ‘motif disqualification’, ‘date déblocage’) sont placés sur les associations correspondantes.<br>
- 3FN :  les informations liées au domaine sont isolées dans ‘domaine’, les indices dans ‘indice’ et les soumissions dans ‘soumission’, sans stockage de données calculé comme le score ou le classement. <br> <br>

# Partie 2
MLD : 
Equipe = (nom_equipe VARCHAR (50), capitaine VARCHAR (50)); <br> 
Joueur = (pseudo VARCHAR (255), email VARCHAR (255), date_inscription DATE, mot_de_passe CHAR (255), pays VARCHAR (255)); <br>
Organisateur = (pseudo VARCHAR (255), email VARCHAR (255), date_inscription DATE, pays VARCHAR (255), mot_de_passe CHAR (255)); <br>
Domaine = (nom_domaine VARCHAR (255)); <br>
Evenement = (nom_evenement VARCHAR (50), description TEXT, debut DATETIME, fin DATETIME, #pseudo); <br>
Epreuve = (titre VARCHAR (50), enonce TEXT, difficulte CHAR (50), points INT, flag TEXT, #nom_domaine, #pseudo, #nom_evenement); <br>
Soumission = (id_soumission INT, date_et_heure DATETIME, flag_propose VARCHAR(255), resultat BOOLEAN, #titre, #pseudo); <br>
Indice = (id_indice INT, texte VARCHAR (255), cout INT, #titre); <br>
appartenir = (#pseudo, date_adhésion DATE, #nom_equipe); <br>
participer = (#nom_equipe, #nom_evenement, date_inscription DATE, date_disqualification DATE, motif_disqualification VARCHAR (255), score INT, classement INT); <br>
debloquer = (#nom_equipe, #id_indice, date_deblocage DATE); <br>

