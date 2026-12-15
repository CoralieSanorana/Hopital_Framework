package app.model;

import javax.persistence.*;

@Entity
@Table(name = "detail_ordonnance")
public class DetailOrdonnance {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "ordonnance_id", nullable = false)
    private Ordonnance ordonnance;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "medicament_id", nullable = false)
    private Medicament medicament;

    @Column(name = "frequence", nullable = false, length = 100)
    private String frequence;

    @Column(name = "duree", nullable = false)
    private Integer duree;

    @Column(name = "unite_duree", nullable = false, length = 10)
    private String uniteDuree;

    public DetailOrdonnance() {}

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public Ordonnance getOrdonnance() { return ordonnance; }
    public void setOrdonnance(Ordonnance ordonnance) { this.ordonnance = ordonnance; }

    public Medicament getMedicament() { return medicament; }
    public void setMedicament(Medicament medicament) { this.medicament = medicament; }

    public String getFrequence() { return frequence; }
    public void setFrequence(String frequence) { this.frequence = frequence; }

    public Integer getDuree() { return duree; }
    public void setDuree(Integer duree) { this.duree = duree; }

    public String getUniteDuree() { return uniteDuree; }
    public void setUniteDuree(String uniteDuree) { this.uniteDuree = uniteDuree; }
}