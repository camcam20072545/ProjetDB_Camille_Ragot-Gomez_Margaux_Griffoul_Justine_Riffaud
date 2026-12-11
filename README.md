# ProjetDB_Camille_Ragot-Gomez_Margaux_Griffoul_Justine_Riffaud

Équipe : Camille Ragot-Gomez, Margaux Griffoul, Justine Riffaud <br> 
Sujet : Sujet n°1 — CTF (Capture The Flag)<br> <br>

<img width="2403" height="2017" alt="projet" src="https://github.com/user-attachments/assets/a5f6bc03-4c98-4689-9052-b08a8ccf092e" />
<br> <br>
Justification des choix de modélisation :
<br>
- Utilisez une spécialisation avec contrainte d'exclusion (‘X’) entre ‘participant’, ‘organisateur’ et ‘joueur’ plutôt qu'une entité unique avec attribut de rôle : organiser ‘participant’ en sous-entité ‘organisateur’ et ‘joueur’ relié par une contrainte d'exclusion (‘X’) permet de distinguer structurellement les rôles et de rattacher directement les associations propres aux organisateurs (‘créer’, ‘concevoir’) et aux joueurs (‘appartenir’, ‘soumettre’) À la bonne sous entité.
<br>
- Porter la disqualification dans l'association ‘participer’ (‘date discalification’, ‘motif disqualification’) plutôt que dans une entité séparée : placer ‘date disqualification’ et ‘motif disqualification’ directement dans l'association ‘participer’ (avec ‘date inscription’) permet d'associer la sanction directement à la participation d'une ‘équipe’ a un ‘événement’ donné, tout en conservant la trace de son inscription.
<br>
- Modéliser ‘soumission’ comme une entité reliée à ‘joueur’ (‘soumettre’) et ‘épreuve’ (‘tenter’) plutôt qu'une simple association : utilisez une entité ‘soumission’ doté de son identifiant (‘id soumission’) et de ses attributs (‘date et heure’, ‘Flag proposé’, ‘résultat’) permet d'enregistrer plusieurs tentatives successives d'un joueur sur une épreuve et de garder l'historique complet des soumissions.
<br>
- Utiliser une entité ‘domaine’ relié à ‘épreuve’ (‘posséder’) plutôt qu'un attribut texte dans ‘épreuve’ : représenter le domaine par une entité dédiée (‘nom domaine’) plutôt que par un simple champ dans ‘épreuve’ permet de centraliser les domaines de cybersécurité, d'éviter les doublons ou faute de frappe et de faciliter le regroupement des épreuves.
<br>
- Calculez le score et le classement plutôt que de les stocker dans le mcd : déduire le score d'une équipe sur un événement à partir des épreuves validées et du coût des indices débloqués (‘débloquer’, ‘cout’) plutôt que de stocker un score figé et vite toute redondance et tout risque d'incohérence lors d'une nouvelle soumission ou du déblocage d'un indice.
<br> <br>
Respect de la Troisième Forme Normale (3FN): <br>
- 1FN : chaque entité possède un identifiant (souligné sur le schéma) et ces attributs sont atomiques.<br>
- 2FN : les attributs non-clés dépendent de la clé de leur entité, et les attributs propres aux liens (‘date adhésion’, ‘date inscription’, ‘date disqualification’, ‘motif disqualification’, ‘date déblocage’) sont placés sur les associations correspondantes.<br>
- 3FN :  les informations liées au domaine sont isolées dans ‘domaine’, les indices dans ‘indice’ et les soumissions dans ‘soumission’, sans stockage de données calculé comme le score ou le classement.
