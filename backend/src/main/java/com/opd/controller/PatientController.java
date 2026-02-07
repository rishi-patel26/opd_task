package com.opd.controller;

import com.opd.entity.Patient;
import com.opd.repository.PatientRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/patients")
public class PatientController {
    
    @Autowired
    private PatientRepository patientRepository;
    
    @PostMapping
    public Patient createPatient(@RequestBody Patient patient) {
        return patientRepository.save(patient);
    }
    
    @GetMapping
    public List<Patient> getAllPatients() {
        return patientRepository.findAll();
    }
    
    @GetMapping("/search")
    public List<Patient> searchPatients(@RequestParam(required = false) String name,
                                       @RequestParam(required = false) String phone) {
        if (name != null) {
            return patientRepository.findByNameContainingIgnoreCase(name);
        }
        if (phone != null) {
            return patientRepository.findByPhone(phone);
        }
        return patientRepository.findAll();
    }
}
