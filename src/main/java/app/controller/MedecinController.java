package app.controller;

import app.model.Medecin;
import app.services.MedecinService;

import main.com.util.SpringContextHolder;
import main.com.annotation.*;
import main.com.model.ModelAndView;

import java.util.List;

@Controller
public class MedecinController {

    private final MedecinService medecinService = SpringContextHolder.getBean(MedecinService.class);

    // 1. Liste des Medecins
    @UrlMapping("/medecins")
    @Autorisation("ADMIN")
    public ModelAndView liste() throws Exception {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("medecin/liste");
        mv.setAttribute("medecins", medecinService.findAllMedecins());
        return mv;
    }

    // 2. Formulaire de saisie (création ou édition)
    @UrlMapping("/medecins/nouveau")
    @Autorisation("ADMIN")
    public ModelAndView formulaireNouveau() {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("medecin/form");
        mv.setAttribute("medecin", new Medecin());
        mv.setAttribute("mode", "create");
        return mv;
    }

    @UrlMapping("/medecins/editer")
    @Autorisation("ADMIN")
    public ModelAndView formulaireEditer(int id) throws Exception {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("medecin/form");
        mv.setAttribute("medecin", medecinService.findMedecinById(id));
        mv.setAttribute("mode", "edit");
        return mv;
    }

    // 3. Enregistrement (Create / Update)
    @UrlMapping(value = "/medecins/enregistrer", method = "POST")
    @Autorisation("ADMIN")
    public ModelAndView enregistrer(Medecin p) throws Exception {
        String message = "Dossier Medecin enregistré.";

        if (p.getId() != null && p.getId() > 0) {
            medecinService.updateMedecin(p);
        } else {
            medecinService.saveMedecin(p);
        }

        ModelAndView mv = new ModelAndView();
        mv.setUrl("medecin/liste");
        mv.setAttribute("medecins", medecinService.findAllMedecins());
        mv.setAttribute("message", message);
        return mv;
    }

    // 4. Fiche détaillée d'un Medecin
    @UrlMapping("/medecins/fiche")
    @Autorisation("ADMIN")
    public ModelAndView fiche(int id) throws Exception {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("medecin/fiche");
        mv.setAttribute("medecin", medecinService.findMedecinById(id));
        return mv;
    }

    // 5. Suppression
    @UrlMapping(value = "/medecins/supprimer", method = "POST")
    @Autorisation("ADMIN")
    public ModelAndView supprimer(int id) throws Exception {
        medecinService.deleteMedecin(id);

        ModelAndView mv = new ModelAndView();
        mv.setUrl("medecin/liste");
        mv.setAttribute("medecins", medecinService.findAllMedecins());
        mv.setAttribute("message", "Medecin supprimé.");
        return mv;
    }

}