package app.services;

import app.model.Utilisateur;
import app.repository.UtilisateurRepository;
import org.springframework.stereotype.Service;

@Service
public class UtilisateurService {

    private final UtilisateurRepository utilisateurRepository;

    public UtilisateurService(UtilisateurRepository utilisateurRepository) {
        this.utilisateurRepository = utilisateurRepository;
    }

    public Utilisateur authentifier(String username, String password) {
        Utilisateur u = utilisateurRepository.findByUsernameAndPassword(username, password)
                .orElse(null);

        if (u != null) {
            String libelle = utilisateurRepository.findRoleLibelleById(u.getRoleId());
            u.setRoleLibelle(libelle);
        }
        return u;
    }

    public Utilisateur findByUsernameAndPassword(String username, String password) {
        return authentifier(username, password);
    }
}