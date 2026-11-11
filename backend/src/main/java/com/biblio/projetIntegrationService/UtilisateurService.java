package com.biblio.projetIntegrationService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.biblio.projetIntegrationModel.Utilisateur;
import com.biblio.projetIntegrationReposotery.UtilisateurRepository;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

@Service
public class UtilisateurService {

    @Autowired
    private UtilisateurRepository repository;

    public Map<String, String> inscrireUtilisateur(Utilisateur utilisateur) {
        Map<String, String> response = new HashMap<>();

        if (repository.existsByEmail(utilisateur.getEmail())) {
            response.put("message", "Cet email est déjà utilisé ");
            return response;
        }

        repository.save(utilisateur);
        response.put("message", "Inscription réussie avec succès ");
        return response;
    }
    public Map<String, Object> connecterUtilisateur(String email, String password) {
        Map<String, Object> response = new HashMap<>();

        Optional<Utilisateur> utilisateurOpt = repository.findByEmail(email);

        if (utilisateurOpt.isEmpty()) {
            response.put("success", false);
            response.put("message", "Email introuvable !");
            return response;
        }

        Utilisateur utilisateur = utilisateurOpt.get();

        if (!utilisateur.getPassword().equals(password)) {
            response.put("success", false);
            response.put("message", "Mot de passe incorrect !");
            return response;
        }

        response.put("success", true);
        response.put("message", "Connexion réussie !");
        response.put("utilisateur", utilisateur);
        return response;
    }
}