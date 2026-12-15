package app.repository;

import app.model.DetailOrdonnance;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface DetailOrdonnanceRepository extends JpaRepository<DetailOrdonnance, Integer> {
}