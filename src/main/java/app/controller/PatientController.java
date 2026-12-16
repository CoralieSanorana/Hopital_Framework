package app.controller;

import app.model.Patient;
import app.model.Consultation;
import app.services.PatientService;
import app.services.QRCode;
import app.services.RabbitMQProducerService;

import main.com.util.SpringContextHolder;
import main.com.annotation.*;
import main.com.model.ModelAndView;

import java.util.List;
import java.util.Map;

@Controller
public class PatientController {

    private final PatientService patientService = SpringContextHolder.getBean(PatientService.class);
    private final QRCode qrcode = new QRCode();
    private String url_qrcode = "http://127.0.0.1:8001";
    private final RabbitMQProducerService rabbitProducer = new RabbitMQProducerService();

    // 1. Liste des patients
    @UrlMapping("/patients")
    @Autorisation("ADMIN")
    public ModelAndView liste() throws Exception {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("patient/liste");
        mv.setAttribute("patients", patientService.findAllPatients());
        return mv;
    }

    // 2. Formulaire de saisie (création ou édition)
    @UrlMapping("/patients/nouveau")
    @Autorisation("ADMIN")
    public ModelAndView formulaireNouveau() {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("patient/form");
        mv.setAttribute("patient", new Patient());
        mv.setAttribute("mode", "create");
        return mv;
    }

    @UrlMapping("/patients/editer")
    @Autorisation("ADMIN")
    public ModelAndView formulaireEditer(int id) throws Exception {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("patient/form");
        mv.setAttribute("patient", patientService.findPatientById(id));
        mv.setAttribute("mode", "edit");
        return mv;
    }

    // 3. Enregistrement (Create / Update)
    @UrlMapping(value = "/patients/enregistrer", method = "POST")
    @Autorisation("ADMIN")
    public ModelAndView enregistrer(Patient p) throws Exception {
        String message = "Dossier patient enregistré.";

        if (p.getId() > 0) {
            patientService.updatePatient(p);
        } else {
            Patient savedPatient = patientService.savePatient(p);
            
            if (savedPatient != null && savedPatient.getId() > 0) {
                try{
                    rabbitProducer.envoyerMessageCreationPatient(savedPatient.getId());
                } catch (Exception e) {
                    e.printStackTrace();
                    message = "Dossier patient enregistré (file d'attente QR code à réessayer).";
                }
            }
        }

        ModelAndView mv = new ModelAndView();
        mv.setUrl("patient/liste");
        mv.setAttribute("patients", patientService.findAllPatients());
        mv.setAttribute("message", message);
        return mv;
    }

    // 4. Fiche détaillée d'un patient (situation médicale)
    @UrlMapping("/patients/fiche")
    @Autorisation("ADMIN")
    public ModelAndView fiche(int id) throws Exception {
        List<Consultation> consultations = patientService.findConsultationsByPatientId(id);
        ModelAndView mv = new ModelAndView();
        mv.setUrl("patient/fiche");
        mv.setAttribute("patient", patientService.findPatientById(id));
        mv.setAttribute("qrcode", url_qrcode);
        mv.setAttribute("consultations", consultations);
        return mv;
    }

    // 5. Suppression
    @UrlMapping(value = "/patients/supprimer", method = "POST")
    @Autorisation("ADMIN")
    public ModelAndView supprimer(int id) throws Exception {
        patientService.deletePatient(id);
        boolean supqr = qrcode.supprimerQrCodePatient(id);

        ModelAndView mv = new ModelAndView();
        mv.setUrl("patient/liste");
        mv.setAttribute("patients", patientService.findAllPatients());
        mv.setAttribute("message", supqr
                ? "Patient et son QR Code supprimés."
                : "Patient supprimé.");
        return mv;
    }

    // Pour recuperer la liste des patients en JSON
    @UrlMapping(value = "/api/patients", method = "GET")
    @RestAPI
    public List<Patient> findAll() throws Exception {
        return patientService.findAllPatients();
    }

    // Recuperer un patient avec ses consultations, parametres et ordonnances detaillees (pour PHP)
    @UrlMapping(value = "/api/patients/detail", method = "GET")
    @RestAPI
    public Map<String, Object> findDetailPatientApi(int id) throws Exception {
        return patientService.findDetailPatient(id);
    }
}