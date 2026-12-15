package app.services;

import app.model.Consultation;
import app.model.EtablissementMedical;
import app.model.Medecin;
import app.model.Parametre;
import app.model.Patient;
import app.repository.ConsultationRepository;
import app.repository.EtablissementMedicalRepository;
import app.repository.MedecinRepository;
import app.repository.PatientRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.sql.Timestamp;
import java.util.List;

@Service
public class ConsultationService {

    private final ConsultationRepository consultationRepository;
    private final PatientRepository patientRepository;
    private final MedecinRepository medecinRepository;
    private final EtablissementMedicalRepository etablissementRepository;

    public ConsultationService(ConsultationRepository consultationRepository,
                               PatientRepository patientRepository,
                               MedecinRepository medecinRepository,
                               EtablissementMedicalRepository etablissementRepository) {
        this.consultationRepository = consultationRepository;
        this.patientRepository = patientRepository;
        this.medecinRepository = medecinRepository;
        this.etablissementRepository = etablissementRepository;
    }

    public List<Consultation> findAllConsultations() {
        return consultationRepository.findAllWithDetails();
    }

    public Consultation findConsultationById(int id) {
        return consultationRepository.findByIdWithDetails(id);
    }

    public List<Patient> findAllPatients() {
        return patientRepository.findAll();
    }

    public List<Medecin> findAllMedecins() {
        return medecinRepository.findAll();
    }

    public List<EtablissementMedical> findAllEtablissements() {
        return etablissementRepository.findAll();
    }

    @Transactional
    public Consultation enregistrerConsultationAvecParametres(Consultation consultation,
                                                            Parametre parametre) {
        Patient patient = patientRepository.findById(consultation.getPatient().getId())
                .orElseThrow(() -> new IllegalArgumentException("Patient introuvable"));
        Medecin medecin = medecinRepository.findById(consultation.getMedecin().getId())
                .orElseThrow(() -> new IllegalArgumentException("Médecin introuvable"));
        EtablissementMedical etablissement = etablissementRepository.findById(consultation.getEtablissement().getId())
                .orElseThrow(() -> new IllegalArgumentException("Établissement médical introuvable"));

        consultation.setPatient(patient);
        consultation.setMedecin(medecin);
        consultation.setEtablissement(etablissement);

        if (consultation.getDateHeure() == null) {
            consultation.setDateHeure(new Timestamp(System.currentTimeMillis()));
        }

        if (parametre != null && aDesParametresRenseignes(parametre)) {
            parametre.setConsultation(consultation);
            consultation.setParametre(parametre);
        }

        return consultationRepository.save(consultation);
    }

    private boolean aDesParametresRenseignes(Parametre p) {
        return (p.getTension() != null && !p.getTension().trim().isEmpty())
                || p.getTemperature() != null
                || p.getPoids() != null
                || p.getBattementCoeur() != null;
    }
}