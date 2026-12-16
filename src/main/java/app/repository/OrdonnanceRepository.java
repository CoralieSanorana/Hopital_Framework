package app.repository;

import app.model.Ordonnance;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

@Repository
public interface OrdonnanceRepository extends JpaRepository<Ordonnance, Integer> {
    @Query("SELECT o FROM Ordonnance o " +
       "JOIN FETCH o.consultation c " +
       "JOIN FETCH c.patient " +
       "JOIN FETCH c.medecin " +
       "ORDER BY o.dateHeure DESC")
    List<Ordonnance> findAllWithDetails();

    @Query("SELECT DISTINCT o FROM Ordonnance o " +
       "JOIN FETCH o.consultation c " +
       "JOIN FETCH c.patient " +
       "JOIN FETCH c.medecin " +
       "LEFT JOIN FETCH o.details d " +
       "LEFT JOIN FETCH d.medicament " +
       "WHERE o.id = :id")
    Ordonnance findByIdWithDetails(@Param("id") Integer id);
    
    @Query("SELECT DISTINCT o FROM Ordonnance o " +
       "LEFT JOIN FETCH o.details d " +
       "LEFT JOIN FETCH d.medicament " +
       "WHERE o.id = :id")
    Ordonnance findByIdWithDetailsOnly(@Param("id") Integer id);
}