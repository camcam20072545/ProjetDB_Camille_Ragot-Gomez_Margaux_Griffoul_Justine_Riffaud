# ProjetDB_Camille_Ragot-Gomez_Margaux_Griffoul_Justine_Riffaud

Équipe : Camille Ragot-Gomez, Margaux Griffoul, Justine Riffaud <br> 
Sujet : Sujet n°1 — CTF (Capture The Flag)<br>

<img width="915" height="1413" alt="mcd_ctf" src="https://github.com/user-attachments/assets/87c22ac7-6720-4b27-8562-d0016a6a2353" /> <br>

2. Justification des choix de modélisation <br>

- Modéliser 'SOUMISSION' comme une entité plutôt qu'une association avec attributs :  
  Utiliser une entité 'SOUMISSION' dotée de son propre identifiant ('id_soumission') plutôt qu'une simple association entre un joueur et une épreuve permet d'enregistrer plusieurs tentatives successives datées ('date_heure_soumission', 'flag_propose', 'est_valide') pour un même couple joueur/épreuve, tout en conservant l'historique complet nécessaire au calcul du score et au départage en cas d'égalité. <br>
- Isoler la disqualification dans une association ternaire dédiée ('DISQUALIFIER') :  
  Recourir à une association ternaire reliant l'organisateur, l'équipe et l'événement ('date_disqualification', 'motif') plutôt que d'ajouter ces attributs à l'inscription permet de tracer l'organisateur responsable de la sanction et d'éviter des valeurs nulles ('NULL') sur l'ensemble des inscriptions normales. <br>
- Utiliser une entité 'DOMAINE' plutôt qu'un attribut texte dans 'EPREUVE' :  
  Représenter le domaine de cybersécurité par une entité dédiée ('id_domaine', 'nom_domaine') plutôt que par un champ texte libre dans 'EPREUVE' permet de garantir l'unicité des catégories, d'éviter les fautes de saisie et de faciliter les recherches ou statistiques par domaine. <br>
- Distinguer la création d'équipe ('CREER_EQUIPE') de l'appartenance ('APPARTENIR') :  
  Séparer le rôle de créateur/capitaine de l'appartenance d'un membre ('date_adhesion') permet d'identifier sans ambiguïté le fondateur de l'équipe tout en gérant l'arrivée des membres et la règle d'appartenance à une seule équipe à la fois. <br>
- Calculer dynamiquement le score et le classement plutôt que de les stocker :  
  Déduire le score d'une équipe sur un événement à partir des épreuves distinctes validées et des indices débloqués ('date_deblocage', 'cout_points') plutôt que de stocker un score figé évite toute redondance et toute désynchronisation lors d'une nouvelle soumission, d'un déblocage d'indice ou d'une disqualification. <br>
- Centraliser les utilisateurs dans 'PARTICIPANT' avec un attribut 'role' :  
  Regrouper joueurs et organisateurs dans une entité unique avec l'attribut 'role' (''JOUEUR'' ou ''ORGANISATEUR'') permet d'éviter la duplication des informations d'inscription et des contraintes d'unicité ('pseudo', 'email'), tout en imposant un rôle unique par participant.

<br>
<br>

3. Respect de la Troisième Forme Normale (3FN) <br>

- 1FN : Chaque entité possède un identifiant unique et ses attributs sont atomiques (aucun champ multivalué ou liste regroupée). <br>
- 2FN : Les identifiants d'entités étant simples, chaque attribut non clé dépend de l'identifiant complet de son entité ; les attributs dépendant d'un lien ('date_inscription', 'date_deblocage', 'date_adhesion', 'date_disqualification', 'motif') sont rattachés à l'association correspondante. <br>
- 3FN : Aucun attribut non clé ne dépend d'un autre attribut non clé : les informations liées au domaine sont isolées dans 'DOMAINE', les données de soumission sont isolées dans 'SOUMISSION', et les données calculées (score, classement) ne sont pas dupliquées.

<br>
<br>

4. Règles métier complémentaires <br>

Les contraintes suivantes complètent le MCD et seront appliquées lors de l'implémentation SQL (contraintes, requêtes ou déclencheurs) :
- Une équipe compte entre 1 et 5 membres et un participant n'appartient qu'à une seule équipe à la fois (ou aucune).
- Seuls les participants au rôle ''JOUEUR'' créent/rejoignent des équipes et soumettent des flags ; seuls ceux au rôle ''ORGANISATEUR'' créent des événements/épreuves et disqualifient des équipes.
- Un joueur ne peut soumettre que pour un événement auquel son équipe est inscrite (et non disqualifiée), pendant la fenêtre ['date_heure_debut', 'date_heure_fin'].
- Une épreuve validée plusieurs fois par des membres d'une même équipe n'est comptabilisée qu'une seule fois dans le score de l'équipe ; en cas d'égalité de score, l'équipe ayant atteint ce score en premier est classée devant.
