package app.services;

import app.model.Patient;
import app.model.Consultation;
import app.repository.ConsultationRepository;
import app.repository.PatientRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class PatientService {

    private final PatientRepository patientRepository;
    private final ConsultationRepository consultationRepository;

    public PatientService(PatientRepository patientRepository, ConsultationRepository consultationRepository) {
        this.patientRepository = patientRepository;
        this.consultationRepository = consultationRepository;
    }

    public List<Patient> findAllPatients() {
        return patientRepository.findAllByOrderByIdAsc();
    }

    public Patient findPatientById(int id) {
        return patientRepository.findById(id).orElse(null);
    }

    public List<Consultation> findConsultationsByPatientId(int patientId) {
        if (patientId <= 0) {
            return null;
        }
        return consultationRepository.findByPatientIdWithDetails(patientId);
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