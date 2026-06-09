# Database Design

## Database Type

PostgreSQL (Supabase)

## Architecture

Multi-Tenant SaaS Architecture

## Primary Key Strategy

UUID

## Core Tables

### tenants

Stores business owners and account information.

### branches

Stores physical business branches.

### contacts

Stores parents, students, members, and leads.

### payments

Stores fee and payment information.

### templates

Stores WhatsApp template metadata.

### message_queue

Stores pending, approved, and sent messages.

### leads

Stores incoming leads and conversion status.

### activity_logs

Stores audit records.

## Extension Tables

### phonics_enrollments

Stores phonics-specific student information.

## Security

* Row Level Security enabled
* Tenant isolation enforced
* Service role used for backend automation

## Future Expansion

Future extension tables:

* gym_memberships
* salon_appointments
* clinic_patients
