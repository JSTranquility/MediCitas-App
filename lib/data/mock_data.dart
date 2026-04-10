import '../models/user.dart';
import '../models/doctor.dart';
import '../models/appointment.dart';

final List<Doctor> mockDoctors = [
  Doctor(
    id: '1',
    name: 'Dr. Carlos Rodríguez',
    specialty: 'Cardiología',
    experience: '15 años',
    photo:
        'https://images.unsplash.com/photo-1615177393114-bd2917a4f74a?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtYWxlJTIwZG9jdG9yJTIwcG9ydHJhaXR8ZW58MXx8fHwxNzc1NzY4MDE5fDA&ixlib=rb-4.1.0&q=80&w=1080',
    rating: 4.8,
    medicalCenter: 'Centro Médico Dominicano',
    location: 'Santo Domingo',
    acceptedInsurance: ['ARS Humano', 'ARS Palic', 'ARS Universal'],
    availableHours: ['09:00', '10:00', '11:00', '14:00', '15:00', '16:00'],
    bio:
        'Especialista en cardiología con más de 15 años de experiencia. Enfocado en la prevención y tratamiento de enfermedades cardiovasculares.',
  ),
  Doctor(
    id: '2',
    name: 'Dra. María Pérez',
    specialty: 'Pediatría',
    experience: '10 años',
    photo:
        'https://images.unsplash.com/photo-1706565029539-d09af5896340?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxmZW1hbGUlMjBkb2N0b3IlMjBwb3J0cmFpdHxlbnwxfHx8fDE3NzU3NjI3MTh8MA&ixlib=rb-4.1.0&q=80&w=1080',
    rating: 4.9,
    medicalCenter: 'Clínica Infantil Los Ángeles',
    location: 'Santiago',
    acceptedInsurance: ['ARS Humano', 'ARS Futuro', 'ARS Universal'],
    availableHours: ['08:00', '09:00', '10:00', '11:00', '15:00', '16:00'],
    bio:
        'Pediatra dedicada al cuidado integral de los niños. Especializada en desarrollo infantil y vacunación.',
  ),
  Doctor(
    id: '3',
    name: 'Dr. Juan Martínez',
    specialty: 'Medicina General',
    experience: '8 años',
    photo:
        'https://images.unsplash.com/photo-1755189118414-14c8dacdb082?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxkb2N0b3IlMjBwb3J0cmFpdCUyMHByb2Zlc3Npb25hbHxlbnwxfHx8fDE3NzU3NjIzNDN8MA&ixlib=rb-4.1.0&q=80&w=1080',
    rating: 4.7,
    medicalCenter: 'Hospital San Rafael',
    location: 'Santo Domingo',
    acceptedInsurance: ['ARS Palic', 'ARS Humano', 'ARS Reservas'],
    availableHours: ['09:00', '10:00', '11:00', '13:00', '14:00', '15:00'],
    bio:
        'Médico general con amplia experiencia en atención primaria. Consultas presenciales y virtuales.',
  ),
  Doctor(
    id: '4',
    name: 'Dra. Ana Santos',
    specialty: 'Ginecología',
    experience: '12 años',
    photo:
        'https://images.unsplash.com/photo-1758691461884-ff702418afde?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxoZWFsdGhjYXJlJTIwd29ya2VyJTIwcG9ydHJhaXR8ZW58MXx8fHwxNzc1Njc3NzQ0fDA&ixlib=rb-4.1.0&q=80&w=1080',
    rating: 4.9,
    medicalCenter: 'Centro de Salud Femenina',
    location: 'Santo Domingo',
    acceptedInsurance: ['ARS Universal', 'ARS Humano', 'ARS Palic'],
    availableHours: ['08:00', '09:00', '10:00', '14:00', '15:00', '16:00'],
    bio:
        'Ginecóloga especializada en salud femenina y embarazo. Atención personalizada y de calidad.',
  ),
  Doctor(
    id: '5',
    name: 'Dr. Roberto Díaz',
    specialty: 'Dermatología',
    experience: '7 años',
    photo:
        'https://images.unsplash.com/photo-1576091358783-a212ec293ff3?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtZWRpY2FsJTIwcHJvZmVzc2lvbmFsJTIwaGlzcGFuaWN8ZW58MXx8fHwxNzc1Nzg2MjIzfDA&ixlib=rb-4.1.0&q=80&w=1080',
    rating: 4.6,
    medicalCenter: 'Clínica Dermatológica Elite',
    location: 'Santiago',
    acceptedInsurance: ['ARS Futuro', 'ARS Palic', 'ARS Universal'],
    availableHours: ['10:00', '11:00', '12:00', '15:00', '16:00', '17:00'],
    bio:
        'Dermatólogo especializado en tratamientos estéticos y médicos para la piel.',
  ),
];

final List<User> mockUsers = [
  User(
    id: 'user1',
    name: 'Juan Pérez',
    email: 'juan@example.com',
    phone: '809-555-0001',
    role: UserRole.paciente,
    cedula: '001-1234567-8',
  ),
  User(
    id: 'user2',
    name: 'María García',
    email: 'maria@example.com',
    phone: '809-555-0003',
    role: UserRole.paciente,
    cedula: '001-9876543-2',
  ),
  User(
    id: 'doc1',
    name: 'Dr. Carlos Rodríguez',
    email: 'carlos@example.com',
    phone: '809-555-0101',
    role: UserRole.medico,
    cedula: '001-0000000-1',
  ),
  User(
    id: 'admin1',
    name: 'Lic. Patricia Herrera',
    email: 'admin@example.com',
    phone: '809-555-0200',
    role: UserRole.admin,
    cedula: '001-0000000-9',
  ),
  User(
    id: 'secretary1',
    name: 'Laura González',
    email: 'laura@example.com',
    phone: '809-555-0002',
    role: UserRole.secretario,
    assignedDoctorId: '1',
  ),
];

final List<Appointment> mockAppointments = [
  Appointment(
    id: 'apt1',
    doctorId: '1',
    patientId: 'user1',
    date: '2026-04-15',
    time: '10:00',
    type: ConsultationType.presencial,
    insurance: 'ARS Humano',
    status: AppointmentStatus.confirmada,
    paymentStatus: PaymentStatus.pagada,
  ),
  Appointment(
    id: 'apt2',
    doctorId: '2',
    patientId: 'user1',
    date: '2026-04-12',
    time: '09:00',
    type: ConsultationType.virtual,
    insurance: 'ARS Humano',
    status: AppointmentStatus.completada,
    paymentStatus: PaymentStatus.pagada,
  ),
  Appointment(
    id: 'apt3',
    doctorId: '3',
    patientId: 'user1',
    date: '2026-04-18',
    time: '14:00',
    type: ConsultationType.presencial,
    status: AppointmentStatus.pendiente,
    paymentStatus: PaymentStatus.pagoPendiente,
  ),
];

final List<String> specialties = [
  'Cardiología',
  'Pediatría',
  'Medicina General',
  'Ginecología',
  'Dermatología',
  'Neurología',
  'Traumatología',
  'Oftalmología',
  'Psiquiatría',
  'Endocrinología',
];

final List<String> insuranceProviders = [
  'ARS Humano',
  'ARS Palic',
  'ARS Universal',
  'ARS Futuro',
  'ARS Reservas',
  'ARS Senasa',
];

final List<String> locations = [
  'Santo Domingo',
  'Santiago',
  'La Romana',
  'San Pedro de Macorís',
  'Puerto Plata',
  'La Vega',
];
