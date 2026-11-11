package com.biblio.projetIntegration;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.persistence.autoconfigure.EntityScan;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication(scanBasePackages = "com.biblio")

@EnableJpaRepositories(basePackages = "com.biblio.projetIntegrationReposotery")

@EntityScan(basePackages = "com.biblio.projetIntegrationModel")

public class ProjetIntegrationApplication {

    public static void main(String[] args) {
        SpringApplication.run(ProjetIntegrationApplication.class, args);
    }
}