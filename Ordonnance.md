# Ajout Ordonnance

**Table a ajouter**:

- medecin {id, nom, prenom, email, specialite}
- etablissement medical (hopital) {id, nom, adresse, contact}
- consutation {id, id_patient, id_medecin, id_etablissement, motif, date, temperature, tension, poids, battement_coeur, diagnostique}
- ordonnance {id, id_consultation, date_heure, remarque}
- medicament {id, nom, prix, description}
- detai_ordonnance {id, id_ordonnance, id_medicament, frequence(combien matin, midi, soir), duree, unite_duree(jours, mois)}

**Page attendue**:

- Page de saisi de consultation {choisir quel patient, quel medecin, quel etablissement, motif, date, paramettres (tension,...), diagnostique}
- Page de saisi d'ordonance {choisir medicaments avec frequence de prise et autres consignes}
- Page fiche patient (tomcat & php) {afficher aussi les historiques de ces consultations}
- Page fiche d'une consultation avec ordonnance qui y correspond
