package app.model;

import javax.persistence.*;

@Entity
@Table(name = "parametre")
public class Parametre {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "consultation_id", nullable = false, unique = true)
    private Consultation consultation;

    @Column(name = "temperature", precision = 4, scale = 1)
    private Double temperature;

    @Column(name = "tension", length = 20)
    private String tension;

    @Column(name = "poids", precision = 6, scale = 2)
    private Double poids;

    @Column(name = "battement_coeur")
    private Integer battementCoeur;

    public Parametre() {}

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public Consultation getConsultation() { return consultation; }
    public void setConsultation(Consultation consultation) { this.consultation = consultation; }

    public Double getTemperature() { return temperature; }
    public void setTemperature(Double temperature) { this.temperature = temperature; }

    public String getTension() { return tension; }
    public void setTension(String tension) { this.tension = tension; }

    public Double getPoids() { return poids; }
    public void setPoids(Double poids) { this.poids = poids; }

    public Integer getBattementCoeur() { return battementCoeur; }
    public void setBattementCoeur(Integer battementCoeur) { this.battementCoeur = battementCoeur; }
}