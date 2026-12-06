package app.controller;

import app.model.Utilisateur;
import app.services.PatientService;
import app.services.UtilisateurService;
import main.com.annotation.*;
import main.com.model.ModelAndView;
import main.com.util.SpringContextHolder;

import javax.servlet.http.HttpSession;

@Controller
public class AuthController {

    private UtilisateurService getUtilisateurService() {
        return SpringContextHolder.getBean(UtilisateurService.class);
    }

    private PatientService getPatientService() {
        return SpringContextHolder.getBean(PatientService.class);
    }

    @UrlMapping("/login")
    public ModelAndView loginPage() {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("auth/login");
        mv.setAttribute("titre", "Connexion - Hôpital");
        return mv;
    }

    @UrlMapping(value = "/login/submit", method = "POST")
    public ModelAndView doLogin(String username, String password, HttpSession session) throws Exception {
        Utilisateur user = getUtilisateurService().findByUsernameAndPassword(username, password);
        ModelAndView mv = new ModelAndView();

        if (user == null) {
            mv.setUrl("auth/login");
            mv.setAttribute("erreur", "Identifiants invalides.");
            return mv;
        }

        session.setAttribute("user", user);
        session.setAttribute("role", user.getRoleLibelle()); // correspond à <param-name>authorisation</param-name> -> role

        if ("ADMIN".equalsIgnoreCase(user.getRoleLibelle())) {
            mv.setUrl("patient/liste");
            mv.setAttribute("patients", getPatientService().findAllPatients());
        } else {
            mv.setUrl("auth/acces_limite");
            mv.setAttribute("user", user);
        }
        return mv;
    }

    @UrlMapping("/logout")
    public ModelAndView logout(HttpSession session) {
        if (session != null) {
            session.invalidate();
        }
        ModelAndView mv = new ModelAndView();
        mv.setUrl("auth/login");
        mv.setAttribute("message", "Déconnexion réussie.");
        return mv;
    }
}