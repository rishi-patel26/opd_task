import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class ApiService {
  private baseUrl = 'http://localhost:8080/api';

  constructor(private http: HttpClient) {}

  // Patient APIs
  getPatients(): Observable<any[]> {
    return this.http.get<any[]>(`${this.baseUrl}/patients`);
  }

  createPatient(patient: any): Observable<any> {
    return this.http.post(`${this.baseUrl}/patients`, patient);
  }

  searchPatients(name?: string, phone?: string): Observable<any[]> {
    let url = `${this.baseUrl}/patients/search?`;
    if (name) url += `name=${name}`;
    if (phone) url += `phone=${phone}`;
    return this.http.get<any[]>(url);
  }

  // Appointment APIs
  getAppointments(): Observable<any[]> {
    return this.http.get<any[]>(`${this.baseUrl}/appointments`);
  }

  getTodayAppointments(): Observable<any[]> {
    return this.http.get<any[]>(`${this.baseUrl}/appointments/today`);
  }

  createAppointment(appointment: any): Observable<any> {
    return this.http.post(`${this.baseUrl}/appointments`, appointment);
  }

  // Consultation APIs
  createConsultation(consultation: any): Observable<any> {
    return this.http.post(`${this.baseUrl}/consultations`, consultation);
  }

  completeConsultation(id: number): Observable<any> {
    return this.http.put(`${this.baseUrl}/consultations/${id}/complete`, {});
  }

  getPatientConsultations(patientId: number): Observable<any[]> {
    return this.http.get<any[]>(`${this.baseUrl}/consultations/patient/${patientId}`);
  }

  getConsultationByAppointment(appointmentId: number): Observable<any> {
    return this.http.get(`${this.baseUrl}/consultations/appointment/${appointmentId}`);
  }
}
