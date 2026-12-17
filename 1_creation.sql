create database ctf_emy_chloe;
use ctf_emy_chloe;

CREATE TABLE Equipe(
   nom_team VARCHAR(50),
   capitaine VARCHAR(50),
   nbre_membres INT,
   date_inscipt VARCHAR(50),
   PRIMARY KEY(nom_team)
);

CREATE TABLE Domaine(
   domaine_cyber VARCHAR(50),
   PRIMARY KEY(domaine_cyber)
);

CREATE TABLE Soumissions(
   date_tentative DATE,
   heure_tentative TIME,
   Flag_soumis VARCHAR(50),
   résultat VARCHAR(50),
   PRIMARY KEY(date_tentative, heure_tentative)
);

CREATE TABLE score(
   id_score_equipe VARCHAR(50),
   nbre_pts INT,
   penalite_indice INT,
   PRIMARY KEY(id_score_equipe)
);

CREATE TABLE Classement(
   id_classement_event VARCHAR(50),
   score_total INT,
   rang INT,
   PRIMARY KEY(id_classement_event)
);

CREATE TABLE Participant(
   pseudo VARCHAR(50),
   mail VARCHAR(50),
   mdp VARCHAR(50),
   date_inscription DATE,
   pays VARCHAR(50),
   nom_team VARCHAR(50),
   PRIMARY KEY(pseudo, mail),
   FOREIGN KEY(nom_team) REFERENCES Equipe(nom_team)
);

CREATE TABLE Organisateur(
   id_organisateur INT,
   pseudo VARCHAR(50) NOT NULL,
   mail VARCHAR(50) NOT NULL,
   PRIMARY KEY(id_organisateur),
   UNIQUE(pseudo, mail),
   FOREIGN KEY(pseudo, mail) REFERENCES Participant(pseudo, mail)
);

CREATE TABLE Evenement(
   id_event INT,
   nom_event VARCHAR(50),
   description VARCHAR(150),
   date_event DATE,
   heure_début TIME,
   heure_fin TIME,
   id_organisateur INT NOT NULL,
   PRIMARY KEY(id_event),
   FOREIGN KEY(id_organisateur) REFERENCES Organisateur(id_organisateur)
);

CREATE TABLE Epreuves(
   titre_epreuve VARCHAR(50),
   énoncé VARCHAR(150),
   niveau VARCHAR(50),
   nbre_points INT,
   flag VARCHAR(50),
   id_organisateur INT NOT NULL,
   id_event INT NOT NULL,
   domaine_cyber VARCHAR(50) NOT NULL,
   PRIMARY KEY(titre_epreuve),
   FOREIGN KEY(id_organisateur) REFERENCES Organisateur(id_organisateur),
   FOREIGN KEY(id_event) REFERENCES Evenement(id_event),
   FOREIGN KEY(domaine_cyber) REFERENCES Domaine(domaine_cyber)
);

CREATE TABLE indice(
   id_indice VARCHAR(50),
   texte VARCHAR(150),
   malus INT,
   titre_epreuve VARCHAR(50) NOT NULL,
   PRIMARY KEY(id_indice),
   FOREIGN KEY(titre_epreuve) REFERENCES Epreuves(titre_epreuve)
);

CREATE TABLE s_inscrit(
   nom_team VARCHAR(50),
   id_event INT,
   PRIMARY KEY(nom_team, id_event),
   FOREIGN KEY(nom_team) REFERENCES Equipe(nom_team),
   FOREIGN KEY(id_event) REFERENCES Evenement(id_event)
);

CREATE TABLE confirme(
   titre_epreuve VARCHAR(50),
   date_tentative DATE,
   heure_tentative TIME,
   PRIMARY KEY(titre_epreuve, date_tentative, heure_tentative),
   FOREIGN KEY(titre_epreuve) REFERENCES Epreuves(titre_epreuve),
   FOREIGN KEY(date_tentative, heure_tentative) REFERENCES Soumissions(date_tentative, heure_tentative)
);

CREATE TABLE Disqualifie(
   id_organisateur INT,
   date_ DATE,
   motif VARCHAR(50),
   nom_team VARCHAR(50) NOT NULL,
   PRIMARY KEY(id_organisateur),
   UNIQUE(nom_team),
   FOREIGN KEY(id_organisateur) REFERENCES Organisateur(id_organisateur),
   FOREIGN KEY(nom_team) REFERENCES Equipe(nom_team)
);

CREATE TABLE comptabilise(
   titre_epreuve VARCHAR(50),
   id_score_equipe VARCHAR(50),
   PRIMARY KEY(titre_epreuve, id_score_equipe),
   FOREIGN KEY(titre_epreuve) REFERENCES Epreuves(titre_epreuve),
   FOREIGN KEY(id_score_equipe) REFERENCES score(id_score_equipe)
);

CREATE TABLE provoque(
   id_score_equipe VARCHAR(50),
   id_classement_event VARCHAR(50),
   PRIMARY KEY(id_score_equipe, id_classement_event),
   FOREIGN KEY(id_score_equipe) REFERENCES score(id_score_equipe),
   FOREIGN KEY(id_classement_event) REFERENCES Classement(id_classement_event)
);
