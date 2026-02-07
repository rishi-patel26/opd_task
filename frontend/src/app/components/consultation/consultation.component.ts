import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../services/api.service';

@Component({
  selector: 'app-consultation',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './consultation.component.html'
})
export class ConsultationComponent implements OnInit {
  appointments: any[] = [];
  patients: any[] = [];
  consultations: any[] = [];
  selectedAppointmentId: number = 0;
  bloodPressure: string = '';
  temperature: string = '';
  notes: string = '';
  selectedPatientId: number | null = null;

  constructor(private api: ApiService) {}

  ngOnInit() {
    this.loadAppointments();
    this.loadPatients();
  }

  loadAppointments() {
    this.api.getTodayAppointments().subscribe(data => {
      this.appointments = data.filter(a => a.status === 'SCHEDULED');
      console.log('Loaded appointments:', this.appointments);
    });
  }

  loadPatients() {
    this.api.getPatients().subscribe(data => this.patients = data);
  }

  saveConsultation() {
    // Validate before sending
    if (!this.selectedAppointmentId || this.selectedAppointmentId === 0 || !this.bloodPressure || !this.temperature) {
      alert('Please fill all required fields');
      return;
    }
    
    // Create properly formatted consultation object
    const consultation = {
      appointment: { id: Number(this.selectedAppointmentId) },
      bloodPressure: this.bloodPressure,
      temperature: this.temperature,
      notes: this.notes
    };
    
    console.log('Sending consultation:', consultation);
    
    this.api.createConsultation(consultation).subscribe(result => {
      console.log('Consultation created:', result);
      this.api.completeConsultation(result.id).subscribe(() => {
        this.loadAppointments();
        // Reset form
        this.selectedAppointmentId = 0;
        this.bloodPressure = '';
        this.temperature = '';
        this.notes = '';
        alert('Consultation saved successfully!');
      });
    }, error => {
      console.error('Error saving consultation:', error);
      alert('Error saving consultation: ' + (error.error?.message || error.message));
    });
  }

  viewPatientHistory() {
    if (this.selectedPatientId) {
      this.api.getPatientConsultations(this.selectedPatientId).subscribe(
        data => this.consultations = data
      );
    }
  }
}
