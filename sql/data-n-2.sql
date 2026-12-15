-- Ajout de colonne pour la table patient
-- cin, adresse, email, pois, taille
alter table patient 
add column cin varchar(15),
add column adresse varchar(100),
add column email varchar(100),
add column poids_kg NUMERIC(12, 2),
add column taille_cm NUMERIC(12, 2);

update patient set cin = '109235485940',
adresse = 'Andoharanofotsy',
email = 'patient@gmail.com';