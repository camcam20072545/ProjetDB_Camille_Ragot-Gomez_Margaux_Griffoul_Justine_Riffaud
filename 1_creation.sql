-- use ctf;

CREATE TABLE if not exists Equipe(
   nom_equipe VARCHAR(50),
   capitaine VARCHAR(50),
   PRIMARY KEY(nom_equipe)
);

CREATE TABLE if not exists Joueur(
   pseudo VARCHAR(255),
   email VARCHAR(255) NOT NULL,
   date_inscription DATE NOT NULL,
   mot_de_passe CHAR(255) NOT NULL,
   pays VARCHAR(255),
   PRIMARY KEY(pseudo),
   UNIQUE(email)
);

CREATE TABLE if not exists Organisateur(
   pseudo VARCHAR(255),
   email VARCHAR(255) NOT NULL,
   date_inscription DATE NOT NULL,
   pays VARCHAR(255),
   mot_de_passe CHAR(255) NOT NULL,
   PRIMARY KEY(pseudo),
   UNIQUE(email)
);

CREATE TABLE if not exists Domaine(
   nom_domaine VARCHAR(255),
   PRIMARY KEY(nom_domaine)
);

CREATE TABLE if not exists Evenement(
   nom_evenement VARCHAR(50),
   description TEXT NOT NULL,
   debut DATETIME NOT NULL,
   fin DATETIME NOT NULL,
   pseudo VARCHAR(255) NOT NULL,
   PRIMARY KEY(nom_evenement),
   FOREIGN KEY(pseudo) REFERENCES Organisateur(pseudo)
);

CREATE TABLE if not exists Epreuve(
   titre VARCHAR(50),
   enonce TEXT NOT NULL,
   difficulte CHAR(50) NOT NULL,
   points INT,
   flag TEXT NOT NULL,
   nom_domaine VARCHAR(255) NOT NULL,
   pseudo VARCHAR(255) NOT NULL,
   nom_evenement VARCHAR(50) NOT NULL,
   PRIMARY KEY(titre),
   FOREIGN KEY(nom_domaine) REFERENCES Domaine(nom_domaine),
   FOREIGN KEY(pseudo) REFERENCES Organisateur(pseudo),
   FOREIGN KEY(nom_evenement) REFERENCES Evenement(nom_evenement)
);

CREATE TABLE if not exists Soumission(
   id_soumission INT,
   date_et_heure DATETIME NOT NULL,
   flag_propose VARCHAR(255) NOT NULL,
   resultat BOOLEAN NOT NULL,
   titre VARCHAR(50) NOT NULL,
   pseudo VARCHAR(255) NOT NULL,
   PRIMARY KEY(id_soumission),
   FOREIGN KEY(titre) REFERENCES Epreuve(titre),
   FOREIGN KEY(pseudo) REFERENCES Joueur(pseudo)
);

CREATE TABLE if not exists Indice(
   id_indice INT,
   texte VARCHAR(255) NOT NULL,
   cout INT NOT NULL,
   titre VARCHAR(50) NOT NULL,
   PRIMARY KEY(id_indice),
   FOREIGN KEY(titre) REFERENCES Epreuve(titre)
);

CREATE TABLE if not exists appartenir(
   pseudo VARCHAR(255),
   date_adhésion DATE NOT NULL,
   nom_equipe VARCHAR(50) NOT NULL,
   PRIMARY KEY(pseudo),
   FOREIGN KEY(pseudo) REFERENCES Joueur(pseudo),
   FOREIGN KEY(nom_equipe) REFERENCES Equipe(nom_equipe)
);

CREATE TABLE if not exists participer(
   nom_equipe VARCHAR(50),
   nom_evenement VARCHAR(50),
   date_inscription DATE NOT NULL,
   date_disqualification DATE,
   motif_disqualification VARCHAR(255),
   score INT NOT NULL,
   classement INT NOT NULL,
   PRIMARY KEY(nom_equipe, nom_evenement),
   UNIQUE(classement),
   FOREIGN KEY(nom_equipe) REFERENCES Equipe(nom_equipe),
   FOREIGN KEY(nom_evenement) REFERENCES Evenement(nom_evenement)
);

CREATE TABLE if not exists debloquer(
   nom_equipe VARCHAR(50),
   id_indice INT,
   date_deblocage DATE NOT NULL,
   PRIMARY KEY(nom_equipe, id_indice),
   FOREIGN KEY(nom_equipe) REFERENCES Equipe(nom_equipe),
   FOREIGN KEY(id_indice) REFERENCES Indice(id_indice)
);