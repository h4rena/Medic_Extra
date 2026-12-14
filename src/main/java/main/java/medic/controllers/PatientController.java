package main.java.medic.controllers;

import java.util.List;

import main.java.annotation.FWController;
import main.java.annotation.RequireAuth;
import main.java.annotation.UrlMapping;
import main.java.annotation.WebApi;
import main.java.medic.model.Patient;
import main.java.medic.service.PatientQrService;
import main.java.medic.service.PatientService;
import main.java.model.ModelAndView;
import main.java.model.Session;

@FWController
public class PatientController {

    private Session session;
    private PatientService service;
    private PatientQrService qrService;

    @UrlMapping(value = "/patients", method = "GET")
    @RequireAuth(role = "admin")
    public ModelAndView liste() {
        ModelAndView mv = new ModelAndView();
        mv.setView("patient/liste");
        mv.addObject("patients", service.getAll());
        return mv;
    }

    @UrlMapping(value = "/patient", method = "GET")
    @RequireAuth(role = "admin")
    public ModelAndView formulaire(String id) {
        ModelAndView mv = new ModelAndView();
        mv.setView("patient/form");
        Patient patient = id == null ? new Patient() : service.getById(id);
        mv.addObject("patient", patient != null ? patient : new Patient());
        return mv;
    }

    @UrlMapping(value = "/patient/qr", method = "GET")
    @RequireAuth(role = "admin")
    public ModelAndView qr(String id) {
        Patient patient = id == null ? null : service.getById(id);
        if (patient == null) {
            return redirect("/url/patients");
        }

        qrService.generate(patient.getId_patient());

        ModelAndView mv = new ModelAndView();
        mv.setView("patient/qr");
        mv.addObject("qrPath", qrService.getPath(patient.getId_patient()).toString());
        return mv;
    }

    @UrlMapping(value = "/patient/delete", method = "POST")
    @RequireAuth(role = "admin")
    public ModelAndView delete(String id) {
        service.delete(id);
        return redirect("/url/patients");
    }

    @UrlMapping(value = "/api/patients", method = "GET")
    @WebApi
    @RequireAuth(role = "admin")
    public List<Patient> apiListe() {
        return service.getAll();
    }

    @UrlMapping(value = "/api/patient", method = "GET")
    @WebApi
    @RequireAuth(role = "admin")
    public Patient apiUn(String id) {
        return service.getById(id);
    }

    @UrlMapping(value = "/mon-dossier", method = "GET")
    @RequireAuth(role = "patient")
    public ModelAndView monDossier() {
        ModelAndView mv = new ModelAndView();
        mv.setView("patient/mon_dossier");
        Object id = session.get("id_patient");
        mv.addObject("patient", id == null ? null : service.getById(id.toString()));
        return mv;
    }

    @UrlMapping(value = "/api/mon-dossier", method = "GET")
    @WebApi
    @RequireAuth(role = "patient")
    public Patient apiMonDossier() {
        Object id = session.get("id_patient");
        return id == null ? null : service.getById(id.toString());
    }

    @UrlMapping(value = "/patient/save", method = "POST")
    @RequireAuth(role = "admin")
    public ModelAndView save(Patient p) {
        Patient saved = service.save(p);
        qrService.generate(saved.getId_patient());
        return redirect("/url/patients");
    }

    private ModelAndView redirect(String cible) {
    ModelAndView mv = new ModelAndView();
    mv.setView("redirect");
    mv.addObject("redirectUrl", cible);
    return mv;
    }

}
