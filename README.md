# ProjetDB_Camille_Ragot-Gomez_Margaux_Griffoul_Justine_Riffaud

trinôme : Justine Riffaud, Margaux Griffoul et Camille Ragot--Gomez <br>

<img width="915" height="1413" alt="mcd_ctf" src="https://github.com/user-attachments/assets/87c22ac7-6720-4b27-8562-d0016a6a2353" /> <br>


A. Gestion des rôles via une entité unique `PARTICIPANT` avec attribut `role` <br>
Choix retenu : Regrouper tous les utilisateurs dans une entité unique `PARTICIPANT` dotée d'un attribut `role` (pouvant prendre exclusivement la valeur `'JOUEUR'` ou `'ORGANISATEUR'`), plutôt que de diviser l'entité en deux entités séparées. <br>
Justification : Un joueur et un organisateur partagent exactement les mêmes attributs d'identification et de profil (`id_participant`, `pseudo`, `email`, `mot_de_passe_hash`, `date_inscription`, `pays`). <br> Utiliser une entité unique évite de dupliquer ces colonnes et les contraintes d'unicité sur `pseudo` et `email` dans deux tables différentes, tout en garantissant qu'un participant ne possède qu'un seul rôle grâce à l'attribut monovalué `role` (contrainte `CHECK (role IN ('JOUEUR', 'ORGANISATEUR'))` en SQL).
<br>
<br>
Séparation des droits par rôle : seuls les participants ayant `role = 'JOUEUR'` peuvent créer une équipe, rejoindre une équipe ou soumettre un flag, et seuls ceux ayant `role = 'ORGANISATEUR'` peuvent créer un événement, rédiger une épreuve ou disqualifier une équipe.
