package com.biblio.projetIntegrationController;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import com.biblio.projetIntegrationModel.Utilisateur;
import com.biblio.projetIntegrationService.UtilisateurService;

import java.util.Map;

@RestController
@RequestMapping("/api/utilisateurs")
@CrossOrigin(origins = "http://localhost:4200")
public class utilisateurController {

    @Autowired
    private UtilisateurService service;

    @PostMapping("/inscrire")
    public ResponseEntity inscrire(@RequestBody Utilisateur utilisateur) {
        Map<String, String> response = service.inscrireUtilisateur(utilisateur);
        return ResponseEntity.ok(response);
    }
    @PostMapping("/login")
    public ResponseEntity login(@RequestBody Utilisateur utilisateur) {
        // Utilisez getMotDePasse() et non getPassword()
        Map<String, Object> response = service.connecterUtilisateur(utilisateur.getEmail(), utilisateur.getPassword());
        return ResponseEntity.ok(response);
    }
    
}