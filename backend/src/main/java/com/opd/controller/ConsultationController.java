package com.opd.controller;

import com.opd.entity.Consultation;
import com.opd.repository.ConsultationRepository;
import com.opd.repository.AppointmentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/consultations")
public class ConsultationController {
    
    @Autowired
    private ConsultationRepository consultationRepository;
    
    @Autowired
    private AppointmentRepository appointmentRepository;
    
    @PostMapping
    public Consultation createConsultation(@RequestBody Consultation consultation) {
        // Ensure appointment is properly loaded from database
        if (consultation.getAppointment() != null && consultation.getAppointment().getId() != null) {
            consultation.setAppointment(appointmentRepository.findById(consultation.getAppointment().getId())
                .orElseThrow(() -> new RuntimeException("Appointment not found")));
        }
        return consultationRepository.save(consultation);
    }
    
    @PutMapping("/{id}/complete")
    public Consultation completeConsultation(@PathVariable Long id) {
        Consultation consultation = consultationRepository.findById(id)
            .orElseThrow(() -> new RuntimeException("Consultation not found"));
        consultation.setCompleted(true);
        consultation.getAppointment().setStatus("COMPLETED");
        appointmentRepository.save(consultation.getAppointment());
        return consultationRepository.save(consultation);
    }
    
    @GetMapping("/patient/{patientId}")
    public List<Consultation> getPatientConsultations(@PathVariable Long patientId) {
        return consultationRepository.findCompletedByPatientId(patientId);
    }
    
    @GetMapping("/appointment/{appointmentId}")
    public Consultation getConsultationByAppointment(@PathVariable Long appointmentId) {
        return consultationRepository.findByAppointmentId(appointmentId).orElse(null);
    }
}
