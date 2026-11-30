package main.java.medic.controllers;

import main.java.annotation.FWController;
import main.java.annotation.RequireAuth;
import main.java.annotation.UrlMapping;
import main.java.medic.model.Utilisateur;
import main.java.medic.service.UtilisateurService;
import main.java.model.ModelAndView;
import main.java.model.Session;
import main.java.utils.Database;

@FWController
public class HomeController {

    private Session session;
    private Database db;
    private UtilisateurService service;

    @UrlMapping(value = "/hello", method = "GET")
    public String hello() {
        return "hello depuis Medic";
    }

    @UrlMapping(value = "/accueil", method = "GET")
    public ModelAndView accueil() {
        ModelAndView mv = new ModelAndView();
        mv.setView("accueil");
        mv.addObject("message", "Bienvenue dans Medic");
        return mv;
    }

    @UrlMapping(value = "/db/test", method = "GET")
    public String testDb() {
        return db.tester();
    }

    @UrlMapping(value = "/login", method = "POST")
    public ModelAndView login(String login, String mot_de_passe) {
        session.clear();
        Utilisateur u = service.authentifier(login, mot_de_passe);
        if (u == null) {
            ModelAndView mv = new ModelAndView();
            mv.setView("utilisateur/login");
            mv.addObject("message", "login ou mot de passe incorrect");
            return mv;
        }
        String roleEffectif = "patient".equals(u.getRole()) ? "patient" : "admin";
        session.set("user", u.getLogin());
        session.set("role", roleEffectif);
        session.set("roleDb", u.getRole());
        session.set("id_medecin", u.getId_medecin());
        session.set("id_patient", u.getId_patient());

        ModelAndView mv = new ModelAndView();
        mv.setView("accueil");
        mv.addObject("message", "Bienvenue " + u.getLogin() + " (" + roleEffectif + ")");
        return mv;
    }

    @UrlMapping(value = "/logout", method = "GET")
    public ModelAndView logout() {
        session.clear();
        ModelAndView mv = new ModelAndView();
        mv.setView("utilisateur/login");
        mv.addObject("message", "Vous êtes déconnecté.");
        return mv;
    }

    @UrlMapping(value = "/profil", method = "GET")
    @RequireAuth
    public String profil() {
        return "user en session = " + session.get("user")
                + " (role DB = " + session.get("roleDb") + ")";
    }

    @UrlMapping(value = "/admin", method = "GET")
    @RequireAuth(role = "admin")
    public String admin() {
        return "espace admin/medecin de " + session.get("user");
    }
}
