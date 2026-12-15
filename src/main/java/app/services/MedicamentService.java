package app.services;

import app.model.Medicament;
import app.repository.MedicamentRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class MedicamentService {

    private final MedicamentRepository medicamentRepository;

    public MedicamentService(MedicamentRepository medicamentRepository) {
        this.medicamentRepository = medicamentRepository;
    }

    public List<Medicament> findAllMedicaments() {
        return medicamentRepository.findAll();
    }

    public Medicament findMedicamentById(int id) {
        return medicamentRepository.findById(id).orElse(null);
    }

    @Transactional
    public Medicament saveMedicament(Medicament Medicament) {
        return medicamentRepository.save(Medicament);
    }

    @Transactional
    public Medicament updateMedicament(Medicament Medicament) {
        return medicamentRepository.save(Medicament);
    }

    @Transactional
    public void deleteMedicament(int id) {
        medicamentRepository.deleteById(id);
    }
}