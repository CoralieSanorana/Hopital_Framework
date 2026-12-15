package app.controller;

import app.model.Medicament;
import app.services.MedicamentService;

import main.com.util.SpringContextHolder;
import main.com.annotation.*;
import main.com.model.ModelAndView;

import java.util.List;

@Controller
public class MedicamentController {

    private final MedicamentService medicamentService = SpringContextHolder.getBean(MedicamentService.class);

    // 1. Liste des Medicaments
    @UrlMapping("/medicaments")
    @Autorisation("ADMIN")
    public ModelAndView liste() throws Exception {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("medicament/liste");
        mv.setAttribute("medicaments", medicamentService.findAllMedicaments());
        return mv;
    }

    // 2. Formulaire de saisie (création ou édition)
    @UrlMapping("/medicaments/nouveau")
    @Autorisation("ADMIN")
    public ModelAndView formulaireNouveau() {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("medicament/form");
        mv.setAttribute("medicament", new Medicament());
        mv.setAttribute("mode", "create");
        return mv;
    }

    @UrlMapping("/medicaments/editer")
    @Autorisation("ADMIN")
    public ModelAndView formulaireEditer(int id) throws Exception {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("medicament/form");
        mv.setAttribute("medicament", medicamentService.findMedicamentById(id));
        mv.setAttribute("mode", "edit");
        return mv;
    }

    // 3. Enregistrement (Create / Update)
    @UrlMapping(value = "/medicaments/enregistrer", method = "POST")
    @Autorisation("ADMIN")
    public ModelAndView enregistrer(Medicament p) throws Exception {
        String message = "Dossier Medicament enregistré.";

        if (p.getId() != null && p.getId() > 0) {
            medicamentService.updateMedicament(p);
        } else {
            medicamentService.saveMedicament(p);
        }

        ModelAndView mv = new ModelAndView();
        mv.setUrl("medicament/liste");
        mv.setAttribute("medicaments", medicamentService.findAllMedicaments());
        mv.setAttribute("message", message);
        return mv;
    }

    // 4. Fiche détaillée d'un Medicament
    @UrlMapping("/medicaments/fiche")
    @Autorisation("ADMIN")
    public ModelAndView fiche(int id) throws Exception {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("medicament/fiche");
        mv.setAttribute("medicament", medicamentService.findMedicamentById(id));
        return mv;
    }

    // 5. Suppression
    @UrlMapping(value = "/medicaments/supprimer", method = "POST")
    @Autorisation("ADMIN")
    public ModelAndView supprimer(int id) throws Exception {
        medicamentService.deleteMedicament(id);

        ModelAndView mv = new ModelAndView();
        mv.setUrl("medicament/liste");
        mv.setAttribute("medicaments", medicamentService.findAllMedicaments());
        mv.setAttribute("message", "medicament supprimé.");
        return mv;
    }

}