# EXTRA-HOPITAL

## Sprint 1: Gestion des patients

CRUD sur les patients.
Table `patient`{id, nom, prenom, date_naissance, lieu_naissance, adresse, tel}

## Sprint 2: Generer QRCode pour chaque patient

- Dans `PatientController`, creer fonction `getAll()`
- Creer un programme autonomme. Recuperer tous les patients, et pour chaque patient : generer QRCode, et saugarder les QRCode.
- QRCode, se refere aux `id`,`url:http://localhost:77/patients/id`. Representer en `jpg`.
- Fiche patient, affiche son QRCode.

## Sprint 2 Prim: appelle PHP

- Taper `url`, rediriger vers `PHP`, et `PHP` appelle `api` de `Framework`.

## Sprint 3: Message Broker

**Explication**:

- a installer : `RABBIT-MQ`
- Le message broker est lancer sur un port `ex:8090`
- Dans le message broker, il y a plusieurs `instances`, et chaque instance peut avoir plusieurs `queue`.
- Les types d'utilisateurs :
    - `producteur` (produit le message): choisi une instance et une queue, puis envoie le message dedans.
    - `consommateur` (consomme les messages): choisi une instance et une queue, puis recupere le message dedans.

**Integration dans Patient**:

- Lorsqu'on cree un nouveau patient, on se comporte entant que `producteur`. Si la creation est un `succes`, on envoie un message dans une `instance` et une `queue` et on envoie un message de type `Patient id: [id] est cree`.
- On cree un `programme autonomme` qui se comporte entant que `consommateur`, il recupere le message dans l'`instance` et `queue` utiliser par `producteur` patient, et s'il y a un nouveau message, qui dit : `Patient id: [id] est cree`, il declanche la `generation de QRCode`.

## Consultation Docteur

- Ordonnance & Parametre (temperature, tension, poids, battement de coeur)
- Ajout de medecin, etablissement medicale, medicament (simple:nom, prix)
- Consultation: patient, medecin, etablissement medical, date_heure
- Une consultation -> paramettre, diagnostique, ordonnance
- Dans une ordonnance: pour chaque medicament affiche la prequence de prise, et durree de la prise
- Et dans fiche Patient, on affiche ses consultations avec paramettre, diagnostique, ordonance

```sql
select pt.matricule, pt.nom, pt.prenom, c.id,
c.patient_id, c.medecin_id, c.etablissement_id,
c.motif, c.diagnostique, c.date_heure,
pa.temperature, pa.tension, pa.tension,
pa.battement_coeur, m.matricule, m.nom, m.prenom,
m.email, e.nom, o.date_heure, o.remarques, me.nom,
dto.frequence, dto.duree, dto.unite_duree
from consultation c
join patient pt on c.patient_id = pt.id
join medecin m on m.id = c.medecin_id
join etablissement_medical e on e.id = c.etablissement_id
join parametre pa on pa.consultation_id = c.id
join ordonnance o on c.id = o.consultation_id
join detail_ordonnance dto on o.id = dto.ordonnance_id
join medicament me on me.id = dto.medicament_id
order by c.date_heure desc;
```
