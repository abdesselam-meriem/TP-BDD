Creation des tables 

CREATE TABLE Agriculteur (
    agriculteur_id NUMBER PRIMARY KEY,
    nom VARCHAR2(100),
    localisation VARCHAR2(100),
    taille_exploitation NUMBER,
    culture_principale VARCHAR2(100)
);

CREATE TABLE Produit_Alimentaire (
    produit_id NUMBER PRIMARY KEY,
    nom VARCHAR2(100),
    categorie VARCHAR2(100),
    valeur_nutritionnelle VARCHAR2(100)
);

CREATE TABLE Marche (
    marche_id NUMBER PRIMARY KEY,
    nom VARCHAR2(100),
    localisation VARCHAR2(100),
    type_marche VARCHAR2(100)
);

CREATE TABLE Production (
    production_id NUMBER PRIMARY KEY,
    agriculteur_id NUMBER REFERENCES Agriculteur(agriculteur_id),
    produit_id NUMBER REFERENCES Produit_Alimentaire(produit_id),
    quantite_produite NUMBER,
    saison VARCHAR2(100)
);

CREATE TABLE Approvisionnement (
    agriculteur_id NUMBER REFERENCES Agriculteur(agriculteur_id),
    produit_id NUMBER REFERENCES Produit_Alimentaire(produit_id),
    marche_id NUMBER REFERENCES Marche(marche_id),
    date_approvisionnement DATE,
    quantite_fournie NUMBER
);


-- 3. Afficher les tables créées
SELECT table_name FROM user_tables WHERE table_name IN ('AGRICULTEUR', 'PRODUIT_ALIMENTAIRE', 'PRODUCTION', 'MARCHE', 'APPROVISIONNEMENT');

-- 4. Ajouter NumTelephone
ALTER TABLE Agriculteur ADD NumTelephone VARCHAR2(15);

-- 5. Contrainte NOT NULL sur Nom et NumTelephone
ALTER TABLE Agriculteur MODIFY Nom NOT NULL;
ALTER TABLE Agriculteur MODIFY NumTelephone NOT NULL;

-- 6. Modifier la longueur de NumTelephone (exemple : agrandir à 20)
ALTER TABLE Agriculteur MODIFY NumTelephone VARCHAR2(20);

-- 7. Renommer NumTelephone en Tel
ALTER TABLE Agriculteur RENAME COLUMN NumTelephone TO Tel;

-- 8. Supprimer la colonne Tel
ALTER TABLE Agriculteur DROP COLUMN Tel;

-- 9. Valeur par défaut pour quantité_produite
ALTER TABLE Production MODIFY quantite_produite DEFAULT 0;

-- 10. Contrainte CHECK pour type_marche
ALTER TABLE Marche ADD CONSTRAINT chk_type_marche CHECK (type_marche IN ('gros', 'détail'));

















-- 11. Insertion des données
INSERT INTO Agriculteur VALUES (1, 'Benali Ahmed', 'Bilda', 5, 'tomates');
INSERT INTO Agriculteur VALUES (2, 'Khelifi Samira', 'Sétif', 12, 'blé dur');
INSERT INTO Agriculteur VALUES (3, 'Touati Mourad', 'Mostaganem', 8, 'pommes de terre');
INSERT INTO Agriculteur VALUES (4, 'Zerrouki Fatma', 'Tizi Ouzou', 3, 'olives');
INSERT INTO Agriculteur VALUES (5, 'Bensaid Rachid', 'Biskra', 15, 'dattes');

INSERT INTO Produit_Alimentaire VALUES (1, 'Blé dur', 'céréale', '340 kcal/100g');
INSERT INTO Produit_Alimentaire VALUES (2, 'Tomates', 'légume', '18 kcal/100g');
INSERT INTO Produit_Alimentaire VALUES (3, 'Pommes de terre', 'tubercule', '77 kcal/100g');
INSERT INTO Produit_Alimentaire VALUES (4, 'Olives', 'fruit', '115 kcal/100g');
INSERT INTO Produit_Alimentaire VALUES (5, 'Dattes Deglet Nour', 'fruit', '277 kcal/100g');

INSERT INTO Marche VALUES (1, 'Marché de gros de Boufarik', 'Bilda', 'gros');
INSERT INTO Marche VALUES (2, 'Souk El Fellah', 'Alger', 'détail');
INSERT INTO Marche VALUES (3, 'Marché de gros de Sétif', 'Sétif', 'gros');
INSERT INTO Marche VALUES (4, 'Marché de détail de Mostaganem', 'Mostaganem', 'détail');
INSERT INTO Marche VALUES (5, 'Marché de gros des dattes de Tolga', 'Biskra', 'gros');

INSERT INTO Production VALUES (1, 2, 1, 30000, 'été 2024');
INSERT INTO Production VALUES (2, 1, 2, 15000, 'printemps 2024');
INSERT INTO Production VALUES (3, 3, 3, 20000, 'hiver 2024');
INSERT INTO Production VALUES (4, 4, 4, 8000, 'automne 2024');
INSERT INTO Production VALUES (5, 5, 5, 25000, 'automne 2024');

INSERT INTO Approvisionnement VALUES (2, 1, 3, TO_DATE('07-01-2024','DD-MM-YYYY'), 10000);
INSERT INTO Approvisionnement VALUES (1, 2, 1, TO_DATE('15-05-2024','DD-MM-YYYY'), 8000);
INSERT INTO Approvisionnement VALUES (3, 3, 4, TO_DATE('20-01-2024','DD-MM-YYYY'), 12000);
INSERT INTO Approvisionnement VALUES (4, 4, 2, TO_DATE('05-12-2024','DD-MM-YYYY'), 5000);
INSERT INTO Approvisionnement VALUES (5, 5, 5, TO_DATE('11-03-2024','DD-MM-YYYY'), 15000);

-- 12. Modifier le nom du marché
UPDATE Marche SET nom = 'Marché Ali Ramli' WHERE nom = 'Souk El Fellah';

-- 13. Supprimer les approvisionnements futurs
DELETE FROM Approvisionnement WHERE date_approvisionnement > SYSDATE;

-- 14. Modifier la contrainte CHECK pour ajouter de nouvelles valeurs
ALTER TABLE Marche DROP CONSTRAINT chk_type_marche;
ALTER TABLE Marche ADD CONSTRAINT chk_type_marche CHECK (type_marche IN ('gros', 'détail', 'local', 'régional', 'national'));













-- 15. Agriculteurs de Mostaganem
SELECT nom FROM Agriculteur WHERE localisation = 'Mostaganem';

-- 16. Agriculteurs produisant du blé
SELECT A.nom 
FROM Agriculteur A
JOIN Production P ON A.agriculteur_id = P.agriculteur_id
JOIN Produit_Alimentaire Pr ON P.produit_id = Pr.produit_id
WHERE Pr.nom = 'Blé dur';

-- 17. Agriculteurs produisant des tomates et approvisionnant Boufarik
SELECT DISTINCT A.nom
FROM Agriculteur A
JOIN Production P ON A.agriculteur_id = P.agriculteur_id
JOIN Produit_Alimentaire Pr ON P.produit_id = Pr.produit_id
JOIN Approvisionnement App ON A.agriculteur_id = App.agriculteur_id AND Pr.produit_id = App.produit_id
JOIN Marche M ON App.marche_id = M.marche_id
WHERE Pr.nom = 'Tomates' AND M.nom = 'Marché de gros de Boufarik';

-- 18. Quantité produite de céréales
SELECT SUM(P.quantite_produite) 
FROM Production P
JOIN Produit_Alimentaire Pr ON P.produit_id = Pr.produit_id
WHERE Pr.categorie = 'céréale';

-- 19. Quantité produite par catégorie
SELECT Pr.categorie, SUM(P.quantite_produite) 
FROM Production P
JOIN Produit_Alimentaire Pr ON P.produit_id = Pr.produit_id
GROUP BY Pr.categorie;

-- 20. Catégorie avec la production maximale
SELECT categorie, Total
FROM (
    SELECT Pr.categorie, SUM(P.quantite_produite) AS Total
    FROM Production P
    JOIN Produit_Alimentaire Pr ON P.produit_id = Pr.produit_id
    GROUP BY Pr.categorie
    ORDER BY Total DESC
)
WHERE ROWNUM = 1;
