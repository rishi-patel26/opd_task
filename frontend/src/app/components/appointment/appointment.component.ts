import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../services/api.service';

@Component({
  selector: 'app-appointment',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './appointment.component.html'
})
export class AppointmentComponent implements OnInit {
  appointments: any[] = [];
  patients: any[] = [];
  selectedPatientId: number = 0;
  appointmentTime: string = '';
  doctorName: string = '';
  minDateTime: string = '';

  constructor(private api: ApiService) {
    // Set minimum datetime to current time
    const now = new Date();
    now.setMinutes(now.getMinutes() - now.getTimezoneOffset());
    this.minDateTime = now.toISOString().slice(0, 16);
  }

  ngOnInit() {
    this.loadAppointments();
    this.loadPatients();
  }

  loadAppointments() {
    this.api.getTodayAppointments().subscribe(data => {
      this.appointments = data;
      console.log('Loaded today appointments:', this.appointments);
    });
  }

  loadPatients() {
    this.api.getPatients().subscribe(data => this.patients = data);
  }

  bookAppointment() {
    // Validate before sending
    if (!this.selectedPatientId || this.selectedPatientId === 0 || !this.appointmentTime || !this.doctorName) {
      alert('Please fill all fields');
      return;
    }
    
    // Format datetime properly for backend (ISO 8601 format)
    // The datetime-local input gives us "YYYY-MM-DDTHH:mm" format
    // We need to convert it to ISO format with seconds
    const formattedDateTime = this.appointmentTime.length === 16 
      ? this.appointmentTime + ':00'  // Add seconds if missing
      : this.appointmentTime;
    
    // Create properly formatted appointment object
    const appointment = {
      patient: { id: Number(this.selectedPatientId) },
      appointmentTime: formattedDateTime,
      doctorName: this.doctorName
    };
    
    console.log('Sending appointment:', appointment);
    
    this.api.createAppointment(appointment).subscribe(() => {
      this.loadAppointments();
      // Reset form
      this.selectedPatientId = 0;
      this.appointmentTime = '';
      this.doctorName = '';
      alert('Appointment booked successfully!');
    }, error => {
      console.error('Error booking appointment:', error);
      alert('Error booking appointment: ' + (error.error?.message || error.message));
    });
  }
}
