package app.repository;

import app.model.Utilisateur;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UtilisateurRepository extends JpaRepository<Utilisateur, Integer> {

    Optional<Utilisateur> findByUsernameAndPassword(String username, String password);

    @Query(value = "SELECT u.* FROM utilisateur u " +
                   "WHERE u.username = :username AND u.password = :password",
           nativeQuery = true)
    Optional<Utilisateur> authentifierBrut(@Param("username") String username,
                                           @Param("password") String password);

    @Query(value = "SELECT r.libelle FROM role r WHERE r.id = :roleId",
           nativeQuery = true)
    String findRoleLibelleById(@Param("roleId") int roleId);
}