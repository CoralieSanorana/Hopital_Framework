package app.services;

import app.model.Consultation;
import app.model.DetailOrdonnance;
import app.model.Ordonnance;
import app.model.Parametre;
import app.model.Patient;
import app.repository.ConsultationRepository;
import app.repository.OrdonnanceRepository;
import app.repository.PatientRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
public class PatientService {

    private final PatientRepository patientRepository;
    private final ConsultationRepository consultationRepository;
    private final OrdonnanceRepository ordonnanceRepository;

    public PatientService(PatientRepository patientRepository,
                          ConsultationRepository consultationRepository,
                          OrdonnanceRepository ordonnanceRepository) {
        this.patientRepository = patientRepository;
        this.consultationRepository = consultationRepository;
        this.ordonnanceRepository = ordonnanceRepository;
    }

    public List<Patient> findAllPatients() {
        return patientRepository.findAllByOrderByIdAsc();
    }

    public Patient findPatientById(int id) {
        return patientRepository.findById(id).orElse(null);
    }

    public List<Consultation> findConsultationsByPatientId(int patientId) {
        if (patientId <= 0) {
            return Collections.emptyList();
        }
        return consultationRepository.findByPatientIdWithDetails(patientId);
    }

    @Transactional(readOnly = true)
    public Map<String, Object> findDetailPatient(int patientId) {
        Patient patient = patientRepository.findById(patientId).orElse(null);
        if (patient == null) {
            return null;
        }

        List<Consultation> consultations = consultationRepository.findByPatientIdWithFullDetails(patientId);
        List<Map<String, Object>> consultationsDetaillees = new ArrayList<>();

        for (Consultation c : consultations) {
            Map<String, Object> ligne = new LinkedHashMap<>();

            Parametre parametre = c.getParametre();
            if (parametre != null) {
                parametre.setConsultation(null);
            }

            Ordonnance ordonnance = null;
            List<DetailOrdonnance> detailOrdonnances = new ArrayList<>();

            if (c.getOrdonnance() != null) {
                ordonnance = ordonnanceRepository.findByIdWithDetailsOnly(c.getOrdonnance().getId());
                if (ordonnance != null) {
                    ordonnance.setConsultation(null);
                    if (ordonnance.getDetails() != null) {
                        for (DetailOrdonnance d : ordonnance.getDetails()) {
                            d.setOrdonnance(null);
                            detailOrdonnances.add(d);
                        }
                        ordonnance.setDetails(null);
                    }
                }
            }

            // Évite la boucle Consultation -> parametre/ordonnance -> Consultation en JSON
            c.setParametre(null);
            c.setOrdonnance(null);

            ligne.put("consultation", c);
            ligne.put("parametre", parametre);
            ligne.put("ordonnance", ordonnance);
            ligne.put("detailOrdonnances", detailOrdonnances);

            consultationsDetaillees.add(ligne);
        }

        Map<String, Object> resultat = new LinkedHashMap<>();
        resultat.put("patient", patient);
        resultat.put("consultations", consultationsDetaillees);
        return resultat;
    }

    @Transactional
    public Patient savePatient(Patient patient) {
        return patientRepository.save(patient);
    }

    @Transactional
    public Patient updatePatient(Patient patient) {
        return patientRepository.save(patient);
    }

    @Transactional
    public void deletePatient(int id) {
        patientRepository.deleteById(id);
    }
}