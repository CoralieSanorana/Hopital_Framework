package app.model;

import javax.persistence.*;
import java.sql.Timestamp;

@Entity
@Table(name = "etablissement_medical")
public class EtablissementMedical {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "nom", nullable = false, length = 120)
    private String nom;

    @Column(name = "adresse", nullable = false, length = 150)
    private String adresse;

    @Column(name = "telephone", length = 30)
    private String telephone;

    @Column(name = "descriptions", columnDefinition = "TEXT")
    private String descriptions;

    @Column(name = "date_creation", nullable = false, updatable = false)
    private Timestamp dateCreation;

    public EtablissementMedical() {}

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getAdresse() { return adresse; }
    public void setAdresse(String adresse) { this.adresse = adresse; }

    public String getTelephone() { return telephone; }
    public void setTelephone(String telephone) { this.telephone = telephone; }

    public String getDescriptions() { return descriptions; }
    public void setDescriptions(String descriptions) { this.descriptions = descriptions; }

    public Timestamp getDateCreation() { return dateCreation; }
    public void setDateCreation(Timestamp dateCreation) { this.dateCreation = dateCreation; }

    @PrePersist
    protected void onCreate() {
        if (this.dateCreation == null) {
            this.dateCreation = new Timestamp(System.currentTimeMillis());
        }
    }
}