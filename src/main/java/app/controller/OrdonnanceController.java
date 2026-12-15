package app.controller;

import app.model.DetailOrdonnance;
import app.model.Medicament;
import app.services.OrdonnanceService;
import main.com.annotation.Autorisation;
import main.com.annotation.Controller;
import main.com.annotation.UrlMapping;
import main.com.model.ModelAndView;
import main.com.util.SpringContextHolder;

import javax.servlet.http.HttpServletRequest;
import java.util.ArrayList;
import java.util.List;

@Controller
public class OrdonnanceController {

    private final OrdonnanceService ordonnanceService =
            SpringContextHolder.getBean(OrdonnanceService.class);

    @UrlMapping("/ordonnances/nouveau")
    @Autorisation("ADMIN")
    public ModelAndView formulaireNouvelleOrdonnance(HttpServletRequest request) {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("ordonnance/form");
        mv.setAttribute("consultations", ordonnanceService.findAllConsultations());
        mv.setAttribute("medicaments", ordonnanceService.findAllMedicaments());

        String consultIdParam = request.getParameter("consultationId");
        if (consultIdParam != null && !consultIdParam.trim().isEmpty()) {
            mv.setAttribute("consultationSelectionneeId", Integer.valueOf(consultIdParam.trim()));
        }
        return mv;
    }

    @UrlMapping(value = "/ordonnances/enregistrer", method = "POST")
    @Autorisation("ADMIN")
    public ModelAndView enregistrerOrdonnance(HttpServletRequest request) {
        int consultationId = Integer.parseInt(request.getParameter("consultationId"));
        String remarques = request.getParameter("remarques");

        String[] medicamentIds = request.getParameterValues("medicamentId");
        String[] frequences = request.getParameterValues("frequence");
        String[] durees = request.getParameterValues("duree");
        String[] unitesDuree = request.getParameterValues("uniteDuree");

        List<DetailOrdonnance> details = new ArrayList<>();
        if (medicamentIds != null) {
            for (int i = 0; i < medicamentIds.length; i++) {
                if (medicamentIds[i] == null || medicamentIds[i].trim().isEmpty()) {
                    continue;
                }

                Medicament med = new Medicament();
                med.setId(Integer.valueOf(medicamentIds[i].trim()));

                DetailOrdonnance detail = new DetailOrdonnance();
                detail.setMedicament(med);
                detail.setFrequence(frequences != null && i < frequences.length ? frequences[i].trim() : "");

                String dureeVal = (durees != null && i < durees.length) ? durees[i].trim() : "";
                detail.setDuree(dureeVal.isEmpty() ? 1 : Integer.valueOf(dureeVal));

                String uniteVal = (unitesDuree != null && i < unitesDuree.length && !unitesDuree[i].trim().isEmpty())
                        ? unitesDuree[i].trim()
                        : "jours";
                detail.setUniteDuree(uniteVal);

                details.add(detail);
            }
        }

        ordonnanceService.creerOrdonnanceAvecDetails(consultationId, remarques, details);

        ModelAndView mv = new ModelAndView();
        mv.setUrl("ordonnance/form");
        mv.setAttribute("consultations", ordonnanceService.findAllConsultations());
        mv.setAttribute("medicaments", ordonnanceService.findAllMedicaments());
        mv.setAttribute("consultationSelectionneeId", consultationId);
        mv.setAttribute("message", "Ordonnance enregistrée avec succès.");
        return mv;
    }

    @UrlMapping("/ordonnances")
    @Autorisation("ADMIN")
    public ModelAndView listeOrdonnances() {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("ordonnance/liste");
        mv.setAttribute("ordonnances", ordonnanceService.findAllOrdonnances());
        return mv;
    }

    @UrlMapping("/ordonnances/fiche")
    @Autorisation("ADMIN")
    public ModelAndView ficheOrdonnance(int id) {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("ordonnance/fiche");
        mv.setAttribute("ordonnance", ordonnanceService.findOrdonnanceById(id));
        return mv;
    }
}