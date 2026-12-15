package app.controller;

import app.model.EtablissementMedical;
import app.services.EtablissementMedicalService;

import main.com.util.SpringContextHolder;
import main.com.annotation.*;
import main.com.model.ModelAndView;

import java.util.List;

@Controller
public class EtablissementMedicalController {

    private final EtablissementMedicalService etablissementMedicalService = SpringContextHolder.getBean(EtablissementMedicalService.class);

    // 1. Liste des etablissementMedicals
    @UrlMapping("/etablissementMedicals")
    @Autorisation("ADMIN")
    public ModelAndView liste() throws Exception {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("etablissementMedical/liste");
        mv.setAttribute("etablissementMedicals", etablissementMedicalService.findAllEtablissementMedicals());
        return mv;
    }

    // 2. Formulaire de saisie (création ou édition)
    @UrlMapping("/etablissementMedicals/nouveau")
    @Autorisation("ADMIN")
    public ModelAndView formulaireNouveau() {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("etablissementMedical/form");
        mv.setAttribute("etablissementMedical", new EtablissementMedical());
        mv.setAttribute("mode", "create");
        return mv;
    }

    @UrlMapping("/etablissementMedicals/editer")
    @Autorisation("ADMIN")
    public ModelAndView formulaireEditer(int id) throws Exception {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("etablissementMedical/form");
        mv.setAttribute("etablissementMedical", etablissementMedicalService.findEtablissementMedicalById(id));
        mv.setAttribute("mode", "edit");
        return mv;
    }

    // 3. Enregistrement (Create / Update)
    @UrlMapping(value = "/etablissementMedicals/enregistrer", method = "POST")
    @Autorisation("ADMIN")
    public ModelAndView enregistrer(EtablissementMedical p) throws Exception {
        String message = "Dossier EtablissementMedical enregistré.";

        if (p.getId() != null && p.getId() > 0) {
            etablissementMedicalService.updateEtablissementMedical(p);
        } else {
            etablissementMedicalService.saveEtablissementMedical(p);
        }

        ModelAndView mv = new ModelAndView();
        mv.setUrl("etablissementMedical/liste");
        mv.setAttribute("etablissementMedicals", etablissementMedicalService.findAllEtablissementMedicals());
        mv.setAttribute("message", message);
        return mv;
    }

    // 4. Fiche détaillée d'un EtablissementMedical
    @UrlMapping("/etablissementMedicals/fiche")
    @Autorisation("ADMIN")
    public ModelAndView fiche(int id) throws Exception {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("etablissementMedical/fiche");
        mv.setAttribute("etablissementMedical", etablissementMedicalService.findEtablissementMedicalById(id));
        return mv;
    }

    // 5. Suppression
    @UrlMapping(value = "/etablissementMedicals/supprimer", method = "POST")
    @Autorisation("ADMIN")
    public ModelAndView supprimer(int id) throws Exception {
        etablissementMedicalService.deleteEtablissementMedical(id);

        ModelAndView mv = new ModelAndView();
        mv.setUrl("etablissementMedical/liste");
        mv.setAttribute("etablissementMedicals", etablissementMedicalService.findAllEtablissementMedicals());
        mv.setAttribute("message", "EtablissementMedical supprimé.");
        return mv;
    }

}