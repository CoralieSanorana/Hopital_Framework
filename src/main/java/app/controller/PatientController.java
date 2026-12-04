package app.controller;

import app.model.Patient;
import app.services.PatientService;
import app.services.QRCode;

import main.com.util.SpringContextHolder;
import main.com.annotation.*;
import main.com.model.ModelAndView;

import java.util.List;

@Controller
public class PatientController {

    private final PatientService patientService = SpringContextHolder.getBean(PatientService.class);
    private final QRCode qrcode = new QRCode();
    private String url_qrcode = "http://127.0.0.1:8001";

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
        if (p.getId() > 0) {
            patientService.updatePatient(p);
        } else {
            patientService.savePatient(p);
        }

        ModelAndView mv = new ModelAndView();
        mv.setUrl("patient/liste");
        mv.setAttribute("patients", patientService.findAllPatients());
        mv.setAttribute("message", "Dossier patient enregistré.");
        return mv;
    }

    // 4. Fiche détaillée d'un patient (situation médicale)
    @UrlMapping("/patients/fiche")
    @Autorisation("ADMIN")
    public ModelAndView fiche(int id) throws Exception {
        ModelAndView mv = new ModelAndView();
        mv.setUrl("patient/fiche");
        mv.setAttribute("patient", patientService.findPatientById(id));
        mv.setAttribute("qrcode", url_qrcode);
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

    // Pour récupérer la liste des patients en JSON
    @UrlMapping(value = "/api/patients", method = "GET")
    @RestAPI
    public List<Patient> findAll() throws Exception {
        return patientService.findAllPatients();
    }

    // Récupérer un seul patient en JSON (pour le serveur PHP)
    @UrlMapping(value = "/api/patients/detail", method = "GET")
    @RestAPI
    public Patient findByIdApi(int id) throws Exception {
        return patientService.findPatientById(id);
    }
}