# OPD Mini Module - Complete Documentation

> A fully functional Outpatient Department (OPD) management system built with Spring Boot, Angular 17, and MySQL.

## 📋 Table of Contents
- [Overview](#overview)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Running the Application](#running-the-application)
- [Application Workflow](#application-workflow)
- [API Documentation](#api-documentation)
- [Troubleshooting](#troubleshooting)
- [Project Structure](#project-structure)
- [Known Issues & Fixes](#known-issues--fixes)

---

## 🎯 Overview

The OPD Mini Module is a demo-ready healthcare management system that covers three core workflows:
1. **Patient Registration** - Register and search patients
2. **Appointment Booking** - Schedule appointments with doctors
3. **Consultation Summary** - Record vitals and consultation notes

This is a simplified, demo-ready application without authentication, perfect for learning or prototyping.

---

## ✨ Features

### Patient Registration Module
- ✅ Add patient with name, gender, age, phone number
- ✅ List all patients in a table
- ✅ Search patients by name (case-insensitive)
- ✅ Search patients by phone number
- ✅ Clean, responsive UI form

### Appointment Booking Module
- ✅ Book appointment for a patient
- ✅ Select patient from dropdown
- ✅ Date/time picker for appointment
- ✅ Doctor name input
- ✅ List today's appointments
- ✅ Display appointment status (SCHEDULED/COMPLETED)
- ✅ Show patient details in appointment list

### Consultation Summary Module
- ✅ Select appointment from scheduled list
- ✅ Record vitals (Blood Pressure, Temperature)
- ✅ Add consultation notes
- ✅ Save and mark consultation as complete
- ✅ Auto-update appointment status to COMPLETED
- ✅ View completed consultations for a patient
- ✅ Patient history dropdown selector

---

## 🛠️ Technology Stack

### Backend
- **Spring Boot** 3.2.0
- **Spring Data JPA** with Hibernate
- **MySQL** 8.0+
- **Lombok** for boilerplate reduction
- **Maven** for dependency management

### Frontend
- **Angular** 17 (Standalone Components)
- **TypeScript** 5.x
- **RxJS** for reactive programming
- **Angular Router** for navigation
- **FormsModule** for two-way data binding

### Database
- **MySQL** 8.0.45
- Auto-created schema with foreign key relationships
- Tables: `patient`, `appointment`, `consultation`

---

## 📦 Prerequisites

Before you begin, ensure you have the following installed:

| Tool | Version | Download Link |
|------|---------|---------------|
| **Node.js** | 18+ | https://nodejs.org/ |
| **Java JDK** | 17+ | https://adoptium.net/ |
| **Maven** | 3.6+ | https://maven.apache.org/download.cgi |
| **MySQL** | 8.0+ | https://dev.mysql.com/downloads/mysql/ |

### Quick Check
Run these commands to verify installations:
```bash
node -v        # Should show v18.x or higher
java -version  # Should show 17.x or higher
mvn -version   # Should show 3.6.x or higher
mysql --version # Should show 8.0.x or higher
```

---

## 🚀 Installation

### Step 1: Clone/Extract the Project
```bash
cd opd-mini-module
```

### Step 2: Install Frontend Dependencies
```bash
cd frontend
npm install
```
This will download ~500MB of Angular dependencies.

### Step 3: Install Backend Dependencies
```bash
cd ../backend
mvn clean install
```
This will download ~100MB of Spring Boot dependencies.

### Step 4: Configure MySQL

1. **Start MySQL Service** (Windows - as Administrator):
   ```bash
   net start MySQL80
   ```

2. **Create Database** (optional - auto-created by app):
   ```bash
   mysql -u root -p
   CREATE DATABASE opd_db;
   exit;
   ```

3. **Update Credentials** (if needed):
   Edit `backend/src/main/resources/application.properties`:
   ```properties
   spring.datasource.username=root
   spring.datasource.password=root
   ```

---

## ▶️ Running the Application

### Option 1: Using Batch Scripts (Windows)

**Start Backend:**
```bash
start-backend.bat
```

**Start Frontend:**
```bash
start-frontend.bat
```

### Option 2: Manual Start

**Terminal 1 - Backend:**
```bash
cd backend
mvn spring-boot:run
```
Wait for: `Started OpdApplication in X seconds`

**Terminal 2 - Frontend:**
```bash
cd frontend
npm start
```
Wait for: `Compiled successfully`

### Access the Application
```
Frontend: http://localhost:4200
Backend API: http://localhost:8080/api
```

---

## 🔄 Application Workflow

### Complete User Flow

1. **Register Patients**
   - Navigate to "Patients" tab
   - Fill in: Name, Gender, Age, Phone
   - Click "Add Patient"
   - Patient appears in the list below

2. **Book Appointments**
   - Navigate to "Appointments" tab
   - Select a patient from dropdown
   - Choose date/time (must be today or future)
   - Enter doctor name
   - Click "Book Appointment"
   - Appointment appears in "Today's Appointments"

3. **Record Consultations**
   - Navigate to "Consultations" tab
   - Select a scheduled appointment from dropdown
   - Enter Blood Pressure (e.g., "120/80")
   - Enter Temperature (e.g., "98.6")
   - Add notes (optional)
   - Click "Save & Complete"
   - Appointment status changes to "COMPLETED"

4. **View Patient History**
   - In "Consultations" tab
   - Select a patient from "Patient Consultation History"
   - View all completed consultations for that patient

---

## 📡 API Documentation

### Base URL
```
http://localhost:8080/api
```

### Patient Endpoints

#### Create Patient
```bash
POST /api/patients
Content-Type: application/json

{
  "name": "John Doe",
  "gender": "Male",
  "age": 35,
  "phone": "9876543210"
}
```

#### Get All Patients
```bash
GET /api/patients
```

#### Search Patients
```bash
GET /api/patients/search?name=John
GET /api/patients/search?phone=9876543210
```

### Appointment Endpoints

#### Create Appointment
```bash
POST /api/appointments
Content-Type: application/json

{
  "patient": {"id": 1},
  "appointmentTime": "2026-02-07T10:00:00",
  "doctorName": "Dr. Sarah Wilson"
}
```

#### Get Today's Appointments
```bash
GET /api/appointments/today
```

#### Get All Appointments
```bash
GET /api/appointments
```

#### Get Patient Appointments
```bash
GET /api/appointments/patient/{patientId}
```

### Consultation Endpoints

#### Create Consultation
```bash
POST /api/consultations
Content-Type: application/json

{
  "appointment": {"id": 1},
  "bloodPressure": "120/80",
  "temperature": "98.6",
  "notes": "Patient is healthy"
}
```

#### Complete Consultation
```bash
PUT /api/consultations/{id}/complete
```

#### Get Patient Consultations
```bash
GET /api/consultations/patient/{patientId}
```

#### Get Consultation by Appointment
```bash
GET /api/consultations/appointment/{appointmentId}
```

---

## 🐛 Troubleshooting

### Common Issues & Solutions

#### Issue: "MySQL service not running"
**Solution:**
```bash
# Windows (as Administrator)
net start MySQL80

# Or use Services app
services.msc → Find MySQL80 → Start
```

#### Issue: "Port 8080 already in use"
**Solution:**
```bash
# Find process using port 8080
netstat -ano | findstr :8080

# Kill the process (replace PID)
taskkill /PID <PID> /F
```

#### Issue: "Port 4200 already in use"
**Solution:**
```bash
# Kill Angular dev server
taskkill /F /IM node.exe
```

#### Issue: "Cannot connect to database"
**Solution:**
1. Check MySQL is running: `Get-Service MySQL80`
2. Verify credentials in `application.properties`
3. Test connection: `mysql -u root -p`

#### Issue: "Maven build fails"
**Solution:**
1. Check Java version: `java -version` (must be 17+)
2. Check JAVA_HOME is set
3. Clear Maven cache: `mvn clean`
4. Retry: `mvn clean install`

#### Issue: "npm install fails"
**Solution:**
1. Clear npm cache: `npm cache clean --force`
2. Delete `node_modules` and `package-lock.json`
3. Retry: `npm install`

#### Issue: "Appointment not showing in dropdown"
**Solution:**
1. Ensure appointment is booked for TODAY
2. Check appointment status is "SCHEDULED"
3. Refresh the Consultations page
4. Check browser console for errors

---

## 📁 Project Structure

```
opd-mini-module/
├── backend/
│   ├── src/main/java/com/opd/
│   │   ├── controller/          # REST Controllers
│   │   │   ├── PatientController.java
│   │   │   ├── AppointmentController.java
│   │   │   └── ConsultationController.java
│   │   ├── entity/              # JPA Entities
│   │   │   ├── Patient.java
│   │   │   ├── Appointment.java
│   │   │   └── Consultation.java
│   │   ├── repository/          # Data Repositories
│   │   │   ├── PatientRepository.java
│   │   │   ├── AppointmentRepository.java
│   │   │   └── ConsultationRepository.java
│   │   └── OpdApplication.java  # Main Application
│   ├── src/main/resources/
│   │   └── application.properties
│   └── pom.xml                  # Maven Dependencies
│
├── frontend/
│   ├── src/app/
│   │   ├── components/
│   │   │   ├── patient/         # Patient Component
│   │   │   ├── appointment/     # Appointment Component
│   │   │   └── consultation/    # Consultation Component
│   │   ├── services/
│   │   │   └── api.service.ts   # HTTP Service
│   │   ├── app.component.ts     # Root Component
│   │   └── app.routes.ts        # Routing Config
│   ├── package.json             # npm Dependencies
│   └── angular.json             # Angular Config
│
├── README.md                    # This file
├── start-backend.bat            # Backend starter
└── start-frontend.bat           # Frontend starter
```

---

## 🔧 Known Issues & Fixes

### Issue 1: Null Values in Database (FIXED ✅)

**Problem:** Form fields were initialized with `null`, causing null values in database.

**Solution Applied:**
- Changed default values from `null` to `0` for numeric fields
- Added validation before form submission
- Updated select dropdowns to use `0` instead of `null`
- Added user-friendly alerts for empty fields

**Files Modified:**
- `frontend/src/app/components/patient/patient.component.ts`
- `frontend/src/app/components/appointment/appointment.component.ts`
- `frontend/src/app/components/consultation/consultation.component.ts`

### Issue 2: @RequestBody Deserialization (FIXED ✅)

**Problem:** Nested objects (e.g., `{ patient: { id: 1 } }`) were being saved with incomplete data.

**Solution Applied:**
- Modified controllers to fetch complete entities from database
- Added explicit getters/setters to all entity classes
- Proper entity loading before saving relationships

**Files Modified:**
- `backend/src/main/java/com/opd/controller/AppointmentController.java`
- `backend/src/main/java/com/opd/controller/ConsultationController.java`
- `backend/src/main/java/com/opd/entity/Patient.java`
- `backend/src/main/java/com/opd/entity/Appointment.java`
- `backend/src/main/java/com/opd/entity/Consultation.java`

### Issue 3: DateTime Format Issues (FIXED ✅)

**Problem:** datetime-local input was sending malformed dates to backend.

**Solution Applied:**
- Added proper datetime formatting in TypeScript
- Added seconds to datetime string if missing
- Set minimum datetime to prevent past dates
- Added step="60" for minute increments

**Files Modified:**
- `frontend/src/app/components/appointment/appointment.component.ts`
- `frontend/src/app/components/appointment/appointment.component.html`

### Issue 4: Empty Appointment Dropdown (FIXED ✅)

**Problem:** Consultations page showed no appointments in dropdown.

**Solution Applied:**
- Added appointment count display
- Added warning message when no appointments available
- Improved dropdown options with more details
- Added console logging for debugging
- Disabled submit button when no appointments

**Files Modified:**
- `frontend/src/app/components/consultation/consultation.component.ts`
- `frontend/src/app/components/consultation/consultation.component.html`

---

## 🎉 Success Indicators

### Backend Started Successfully:
```
Started OpdApplication in X seconds
Tomcat started on port(s): 8080
```

### Frontend Compiled Successfully:
```
✔ Compiled successfully.
Angular Live Development Server is listening on localhost:4200
```

### Full System Running:
- ✅ Frontend: http://localhost:4200 (shows UI)
- ✅ Backend: http://localhost:8080/api/patients (returns JSON)
- ✅ MySQL: Service running
- ✅ Can register patients
- ✅ Can book appointments
- ✅ Can record consultations

---

## 📊 Database Schema

### Patient Table
```sql
CREATE TABLE patient (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255),
  gender VARCHAR(50),
  age INT,
  phone VARCHAR(20)
);
```

### Appointment Table
```sql
CREATE TABLE appointment (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  patient_id BIGINT,
  appointment_time DATETIME,
  doctor_name VARCHAR(255),
  status VARCHAR(50) DEFAULT 'SCHEDULED',
  FOREIGN KEY (patient_id) REFERENCES patient(id)
);
```

### Consultation Table
```sql
CREATE TABLE consultation (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  appointment_id BIGINT,
  blood_pressure VARCHAR(50),
  temperature VARCHAR(50),
  notes TEXT,
  completed BOOLEAN DEFAULT FALSE,
  FOREIGN KEY (appointment_id) REFERENCES appointment(id)
);
```

---

## 🎓 Learning Resources

### Spring Boot
- Official Docs: https://spring.io/projects/spring-boot
- Spring Data JPA: https://spring.io/projects/spring-data-jpa

### Angular
- Official Docs: https://angular.io/docs
- Angular CLI: https://angular.io/cli

### MySQL
- Official Docs: https://dev.mysql.com/doc/

---

## 📝 License

This is a demo project for educational purposes.

---

## 👥 Support

For issues or questions:
1. Check the Troubleshooting section above
2. Review console logs for errors
3. Verify all prerequisites are installed
4. Ensure MySQL service is running

---

## 🚀 Quick Start Summary

```bash
# 1. Install dependencies
cd frontend && npm install
cd ../backend && mvn clean install

# 2. Start MySQL
net start MySQL80

# 3. Start backend (Terminal 1)
cd backend && mvn spring-boot:run

# 4. Start frontend (Terminal 2)
cd frontend && npm start

# 5. Access application
# http://localhost:4200
```

---

**Status:** ✅ Fully Functional and Ready to Use

**Last Updated:** February 7, 2026

**Version:** 1.0.0
