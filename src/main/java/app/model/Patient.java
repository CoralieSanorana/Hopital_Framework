package app.model;

import javax.persistence.*;
import java.sql.Date;
import java.sql.Timestamp;

@Entity
@Table(name = "patient")
public class Patient {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(name = "matricule")
    private String matricule;

    @Column(name = "nom")
    private String nom;

    @Column(name = "prenom")
    private String prenom;

    @Column(name = "date_naissance")
    private Date date_naissance;

    @Column(name = "sexe")
    private String sexe;

    @Column(name = "telephone")
    private String telephone;

    @Column(name = "groupe_sanguin")
    private String groupeSanguin;

    @Column(name = "situation_medicale")
    private String situationMedicale;

    @Column(name = "date_admission", insertable = false, updatable = false)
    private Timestamp dateAdmission;

    @Column(name = "cin")
    private String cin;

    @Column(name = "adresse")
    private String adresse;

    @Column(name = "email")
    private String email;

    @Column(name = "poids_kg")
    private double poids_kg;

    @Column(name = "taille_cm")
    private double taille_cm;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getMatricule() { return matricule; }
    public void setMatricule(String matricule) { this.matricule = matricule; }
    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }
    public String getPrenom() { return prenom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }
    public Date getDate_naissance() { return date_naissance; }
    public void setDate_naissance(Date date_naissance) { this.date_naissance = date_naissance; }
    public String getSexe() { return sexe; }
    public void setSexe(String sexe) { this.sexe = sexe; }
    public String getTelephone() { return telephone; }
    public void setTelephone(String telephone) { this.telephone = telephone; }
    public String getGroupeSanguin() { return groupeSanguin; }
    public void setGroupeSanguin(String groupeSanguin) { this.groupeSanguin = groupeSanguin; }
    public String getSituationMedicale() { return situationMedicale; }
    public void setSituationMedicale(String situationMedicale) { this.situationMedicale = situationMedicale; }
    public Timestamp getDateAdmission() { return dateAdmission; }
    public void setDateAdmission(Timestamp dateAdmission) { this.dateAdmission = dateAdmission; }
    public String getCin() { return cin; }
    public void setCin(String cin) { this.cin = cin; }
    public String getAdresse() { return adresse; }
    public void setAdresse(String adresse) { this.adresse = adresse; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public double getPoids_kg() { return poids_kg; }
    public void setPoids_kg(double poids_kg) { this.poids_kg = poids_kg; }
    public double getTaille_cm() { return taille_cm; }
    public void setTaille_cm(double taille_cm) { this.taille_cm = taille_cm; }
}