package main.java.medic.service;

import main.java.medic.model.Utilisateur;
import main.java.medic.repository.UtilisateurRepository;

import org.springframework.stereotype.Service;

@Service
public class UtilisateurService {

    private final UtilisateurRepository repository;

    public UtilisateurService(UtilisateurRepository repository) {
        this.repository = repository;
    }

    public Utilisateur authentifier(String login, String motDePasse) {
        if (login == null || login.isBlank()) {
            return null;
        }
        Utilisateur u = repository.findByLogin(login).orElse(null);
        if (u == null || motDePasse == null || !motDePasse.equals(u.getMot_de_passe())) {
            return null;
        }
        return u;
    }
}
