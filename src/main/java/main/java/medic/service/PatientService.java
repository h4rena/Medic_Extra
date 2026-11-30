package main.java.medic.service;

import java.util.List;

import main.java.medic.model.Patient;
import main.java.medic.repository.PatientRepository;

import org.springframework.stereotype.Service;

@Service
public class PatientService {

    private final PatientRepository repository;

    public PatientService(PatientRepository repository) {
        this.repository = repository;
    }

    public List<Patient> getAll() {
        return repository.findAll();
    }

    public Patient getById(String id) {
        return repository.findById(id).orElse(null);
    }

    public Patient save(Patient p) {
        if (p.getId_patient() != null && p.getId_patient().isBlank()) {
            p.setId_patient(null);
        }
        return repository.save(p);
    }

    public void delete(String id) {
        repository.deleteById(id);
    }
}
