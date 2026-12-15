package app.services;

import app.model.Consultation;
import app.model.DetailOrdonnance;
import app.model.Medicament;
import app.model.Ordonnance;
import app.repository.ConsultationRepository;
import app.repository.MedicamentRepository;
import app.repository.OrdonnanceRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.sql.Timestamp;
import java.util.List;

@Service
public class OrdonnanceService {

    private final OrdonnanceRepository ordonnanceRepository;
    private final ConsultationRepository consultationRepository;
    private final MedicamentRepository medicamentRepository;

    public OrdonnanceService(OrdonnanceRepository ordonnanceRepository,
                             ConsultationRepository consultationRepository,
                             MedicamentRepository medicamentRepository) {
        this.ordonnanceRepository = ordonnanceRepository;
        this.consultationRepository = consultationRepository;
        this.medicamentRepository = medicamentRepository;
    }

    public List<Consultation> findAllConsultations() {
        return consultationRepository.findAllWithDetails();
    }

    public List<Medicament> findAllMedicaments() {
        return medicamentRepository.findAll();
    }

    @Transactional
    public Ordonnance creerOrdonnanceAvecDetails(int consultationId,
                                                String remarques,
                                                List<DetailOrdonnance> details) {
        Consultation consultation = consultationRepository.findById(consultationId)
                .orElseThrow(() -> new IllegalArgumentException("Consultation introuvable : " + consultationId));

        Ordonnance ordonnance = new Ordonnance();
        ordonnance.setConsultation(consultation);
        ordonnance.setDateHeure(new Timestamp(System.currentTimeMillis()));
        ordonnance.setRemarques(remarques);
        consultation.setOrdonnance(ordonnance);

        if (details != null) {
            for (DetailOrdonnance detail : details) {
                if (detail.getMedicament() != null && detail.getMedicament().getId() != null) {
                    Medicament med = medicamentRepository.findById(detail.getMedicament().getId())
                            .orElseThrow(() -> new IllegalArgumentException(
                                    "Médicament introuvable : " + detail.getMedicament().getId()));
                    detail.setMedicament(med);
                    detail.setOrdonnance(ordonnance);
                    ordonnance.getDetails().add(detail);
                }
            }
        }

        return ordonnanceRepository.save(ordonnance);
    }

    public List<Ordonnance> findAllOrdonnances() {
        return ordonnanceRepository.findAllWithDetails();
    }

    public Ordonnance findOrdonnanceById(int id) {
        return ordonnanceRepository.findByIdWithDetails(id);
    }
}