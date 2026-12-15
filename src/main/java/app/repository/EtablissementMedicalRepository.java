package app.repository;

import app.model.EtablissementMedical;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface EtablissementMedicalRepository extends JpaRepository<EtablissementMedical, Integer> {
}