package com.opd.repository;

import com.opd.entity.Appointment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.time.LocalDateTime;
import java.util.List;

public interface AppointmentRepository extends JpaRepository<Appointment, Long> {
    @Query("SELECT a FROM Appointment a WHERE DATE(a.appointmentTime) = CURRENT_DATE")
    List<Appointment> findTodayAppointments();
    
    List<Appointment> findByPatientId(Long patientId);
}
