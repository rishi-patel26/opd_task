package com.opd.repository;

import com.opd.entity.Consultation;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.util.List;
import java.util.Optional;

public interface ConsultationRepository extends JpaRepository<Consultation, Long> {
    Optional<Consultation> findByAppointmentId(Long appointmentId);
    
    @Query("SELECT c FROM Consultation c WHERE c.appointment.patient.id = ?1 AND c.completed = true")
    List<Consultation> findCompletedByPatientId(Long patientId);
}
