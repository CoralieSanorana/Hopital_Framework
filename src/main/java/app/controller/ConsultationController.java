package app.controller;

import app.model.Consultation;
import app.model.EtablissementMedical;
import app.model.Medecin;
import app.model.Parametre;
import app.model.Patient;
import app.services.ConsultationService;
import app.services.OrdonnanceService;
import main.com.annotation.Autorisation;
import main.com.annotation.Controller;
import main.com.annotation.UrlMapping;
import main.com.model.ModelAndView;
import main.com.util.SpringContextHolder;

import javax.servlet.http.HttpServletRequest;
import java.sql.Timestamp;
import java.time.LocalDateTime;

@Controller
public class ConsultationController {

    private final ConsultationService consultationService =
            SpringContextHolder.getBean(ConsultationService.class);

    private final OrdonnanceService ordonnanceService =
            SpringContextHolder.getBean(OrdonnanceService.class);

    @UrlMapping("/consultations/nouveau")
    @Autorisation("ADMIN")
    public ModelAndView formulaireNouvelleConsultation() {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("consultation/form");
        mv.setAttribute("patients", consultationService.findAllPatients());
        mv.setAttribute("medecins", consultationService.findAllMedecins());
        mv.setAttribute("etablissements", consultationService.findAllEtablissements());
        return mv;
    }

    @UrlMapping(value = "/consultations/enregistrer", method = "POST")
    @Autorisation("ADMIN")
    public ModelAndView enregistrerConsultation(HttpServletRequest request) {
        int patientId = Integer.parseInt(request.getParameter("patientId"));
        int medecinId = Integer.parseInt(request.getParameter("medecinId"));
        int etablissementId = Integer.parseInt(request.getParameter("etablissementId"));
        String motif = request.getParameter("motif");
        String diagnostique = request.getParameter("diagnostique");
        String dateHeureStr = request.getParameter("dateHeure");

        Patient patient = new Patient();
        patient.setId(patientId);

        Medecin medecin = new Medecin();
        medecin.setId(medecinId);

        EtablissementMedical etablissement = new EtablissementMedical();
        etablissement.setId(etablissementId);

        Consultation consultation = new Consultation();
        consultation.setPatient(patient);
        consultation.setMedecin(medecin);
        consultation.setEtablissement(etablissement);
        consultation.setMotif(motif);
        consultation.setDiagnostique(diagnostique);

        if (dateHeureStr != null && !dateHeureStr.trim().isEmpty()) {
            String normalized = dateHeureStr.length() == 16 ? dateHeureStr + ":00" : dateHeureStr;
            consultation.setDateHeure(Timestamp.valueOf(LocalDateTime.parse(normalized)));
        }

        Parametre parametre = new Parametre();
        String tension = request.getParameter("tension");
        if (tension != null && !tension.trim().isEmpty()) {
            parametre.setTension(tension.trim());
        }

        String tempStr = request.getParameter("temperature");
        if (tempStr != null && !tempStr.trim().isEmpty()) {
            parametre.setTemperature(Double.valueOf(tempStr.trim()));
        }

        String poidsStr = request.getParameter("poids");
        if (poidsStr != null && !poidsStr.trim().isEmpty()) {
            parametre.setPoids(Double.valueOf(poidsStr.trim()));
        }

        String battementStr = request.getParameter("battementCoeur");
        if (battementStr != null && !battementStr.trim().isEmpty()) {
            parametre.setBattementCoeur(Integer.valueOf(battementStr.trim()));
        }

        Consultation saved = consultationService.enregistrerConsultationAvecParametres(consultation, parametre);

        ModelAndView mv = new ModelAndView();
        mv.setUrl("ordonnance/form");
        mv.setAttribute("consultations", ordonnanceService.findAllConsultations());
        mv.setAttribute("medicaments", ordonnanceService.findAllMedicaments());
        mv.setAttribute("consultationSelectionneeId", saved.getId());
        mv.setAttribute("message", "Consultation enregistrée. Vous pouvez maintenant créer l'ordonnance.");
        return mv;
    }

    @UrlMapping("/consultations")
    @Autorisation("ADMIN")
    public ModelAndView listeConsultations() {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("consultation/liste");
        mv.setAttribute("consultations", consultationService.findAllConsultations());
        return mv;
    }

    @UrlMapping("/consultations/fiche")
    @Autorisation("ADMIN")
    public ModelAndView ficheConsultation(int id) {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("consultation/fiche");
        mv.setAttribute("consultation", consultationService.findConsultationById(id));
        return mv;
    }
}