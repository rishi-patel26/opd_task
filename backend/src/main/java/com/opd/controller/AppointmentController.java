package com.opd.controller;

import com.opd.entity.Appointment;
import com.opd.repository.AppointmentRepository;
import com.opd.repository.PatientRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/appointments")
public class AppointmentController {
    
    @Autowired
    private AppointmentRepository appointmentRepository;
    
    @Autowired
    private PatientRepository patientRepository;
    
    @PostMapping
    public Appointment createAppointment(@RequestBody Appointment appointment) {
        // Ensure patient is properly loaded from database
        if (appointment.getPatient() != null && appointment.getPatient().getId() != null) {
            appointment.setPatient(patientRepository.findById(appointment.getPatient().getId())
                .orElseThrow(() -> new RuntimeException("Patient not found")));
        }
        return appointmentRepository.save(appointment);
    }
    
    @GetMapping
    public List<Appointment> getAllAppointments() {
        return appointmentRepository.findAll();
    }
    
    @GetMapping("/today")
    public List<Appointment> getTodayAppointments() {
        return appointmentRepository.findTodayAppointments();
    }
    
    @GetMapping("/patient/{patientId}")
    public List<Appointment> getPatientAppointments(@PathVariable Long patientId) {
        return appointmentRepository.findByPatientId(patientId);
    }
}
