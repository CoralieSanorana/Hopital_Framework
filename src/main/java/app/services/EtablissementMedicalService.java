package app.services;

import app.model.EtablissementMedical;
import app.repository.EtablissementMedicalRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class EtablissementMedicalService {

    private final EtablissementMedicalRepository etablissementRepository;

    public EtablissementMedicalService(EtablissementMedicalRepository etablissementRepository) {
        this.etablissementRepository = etablissementRepository;
    }

    public List<EtablissementMedical> findAllEtablissementMedicals() {
        return etablissementRepository.findAll();
    }

    public EtablissementMedical findEtablissementMedicalById(int id) {
        return etablissementRepository.findById(id).orElse(null);
    }

    @Transactional
    public EtablissementMedical saveEtablissementMedical(EtablissementMedical EtablissementMedical) {
        return etablissementRepository.save(EtablissementMedical);
    }

    @Transactional
    public EtablissementMedical updateEtablissementMedical(EtablissementMedical EtablissementMedical) {
        return etablissementRepository.save(EtablissementMedical);
    }

    @Transactional
    public void deleteEtablissementMedical(int id) {
        etablissementRepository.deleteById(id);
    }
}