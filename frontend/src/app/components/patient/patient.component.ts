import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../services/api.service';

@Component({
  selector: 'app-patient',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './patient.component.html'
})
export class PatientComponent implements OnInit {
  patients: any[] = [];
  patient = { name: '', gender: '', age: 0, phone: '' };
  searchTerm = '';

  constructor(private api: ApiService) {}

  ngOnInit() {
    this.loadPatients();
  }

  loadPatients() {
    this.api.getPatients().subscribe(data => this.patients = data);
  }

  addPatient() {
    // Validate before sending
    if (!this.patient.name || !this.patient.gender || !this.patient.age || !this.patient.phone) {
      alert('Please fill all fields');
      return;
    }
    
    this.api.createPatient(this.patient).subscribe(() => {
      this.loadPatients();
      this.patient = { name: '', gender: '', age: 0, phone: '' };
    });
  }

  search() {
    if (this.searchTerm) {
      this.api.searchPatients(this.searchTerm, this.searchTerm).subscribe(
        data => this.patients = data
      );
    } else {
      this.loadPatients();
    }
  }
}
