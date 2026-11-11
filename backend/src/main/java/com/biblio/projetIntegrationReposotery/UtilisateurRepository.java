package com.biblio.projetIntegrationReposotery;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import com.biblio.projetIntegrationModel.Utilisateur;

public interface UtilisateurRepository extends JpaRepository<Utilisateur, Long> {
    boolean existsByEmail(String email);
    Optional<Utilisateur> findByEmail(String email);
}