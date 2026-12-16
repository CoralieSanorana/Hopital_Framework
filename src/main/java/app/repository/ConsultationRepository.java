package app.repository;

import app.model.Consultation;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

@Repository
public interface ConsultationRepository extends JpaRepository<Consultation, Integer> {
    @Query("SELECT c FROM Consultation c " +
       "JOIN FETCH c.patient " +
       "JOIN FETCH c.medecin " +
       "JOIN FETCH c.etablissement " +
       "ORDER BY c.dateHeure DESC")
    List<Consultation> findAllWithDetails();

    @Query("SELECT c FROM Consultation c " +
       "JOIN FETCH c.patient " +
       "JOIN FETCH c.medecin " +
       "JOIN FETCH c.etablissement " +
       "LEFT JOIN FETCH c.parametre " +
       "LEFT JOIN FETCH c.ordonnance " +
       "WHERE c.id = :id")
    Consultation findByIdWithDetails(@Param("id") Integer id);

    @Query("SELECT DISTINCT c FROM Consultation c " +
       "JOIN FETCH c.medecin " +
       "JOIN FETCH c.etablissement " +
       "LEFT JOIN FETCH c.ordonnance " +
       "WHERE c.patient.id = :patientId " +
       "ORDER BY c.dateHeure DESC")
    List<Consultation> findByPatientIdWithDetails(@Param("patientId") Integer patientId);

    @Query("SELECT DISTINCT c FROM Consultation c " +
       "JOIN FETCH c.medecin " +
       "JOIN FETCH c.etablissement " +
       "LEFT JOIN FETCH c.parametre " +
       "LEFT JOIN FETCH c.ordonnance " +
       "WHERE c.patient.id = :patientId " +
       "ORDER BY c.dateHeure DESC")
    List<Consultation> findByPatientIdWithFullDetails(@Param("patientId") Integer patientId);
}