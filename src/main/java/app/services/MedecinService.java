package app.services;

import app.model.Medecin;
import app.repository.MedecinRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class MedecinService {

    private final MedecinRepository medecinRepository;

    public MedecinService(MedecinRepository medecinRepository) {
        this.medecinRepository = medecinRepository;
    }

    public List<Medecin> findAllMedecins() {
        return medecinRepository.findAll();
    }

    public Medecin findMedecinById(int id) {
        return medecinRepository.findById(id).orElse(null);
    }

    @Transactional
    public Medecin saveMedecin(Medecin Medecin) {
        return medecinRepository.save(Medecin);
    }

    @Transactional
    public Medecin updateMedecin(Medecin Medecin) {
        return medecinRepository.save(Medecin);
    }

    @Transactional
    public void deleteMedecin(int id) {
        medecinRepository.deleteById(id);
    }
}