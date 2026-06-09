# Row Level Security (RLS) Strategy

## Purpose

The Local Business Automation Suite is a multi-tenant SaaS platform.

Multiple businesses share the same PostgreSQL database.

Examples:

* Mom's Phonics Academy
* PowerFit Gym
* Future Clinic
* Future Salon

Each business must only be able to access its own data.

Row Level Security (RLS) is used to enforce tenant isolation at the database level.

---

# Security Model

Every business receives a unique:

* tenant_id

Every business-owned record contains:

* tenant_id

Examples:

* contacts.tenant_id
* payments.tenant_id
* leads.tenant_id
* templates.tenant_id
* message_queue.tenant_id

This allows PostgreSQL to determine which rows belong to which tenant.

---

# Isolation Rule

A tenant may:

* View its own data
* Create its own data
* Update its own data
* Delete its own data

A tenant may not:

* View another tenant's data
* Update another tenant's data
* Delete another tenant's data

---

# Example

Tenant A:

Mom's Phonics Academy

tenant_id:

11111111-1111-1111-1111-111111111111

Tenant B:

PowerFit Gym

tenant_id:

22222222-2222-2222-2222-222222222222

If Tenant A runs:

SELECT * FROM contacts;

Only contacts where:

contacts.tenant_id = Tenant A tenant_id

should be returned.

PowerFit Gym contacts must never be visible.

---

# Protected Tables

RLS is enabled on:

* tenants
* branches
* contacts
* payments
* templates
* message_queue
* leads
* phonics_enrollments
* activity_logs
* tenant_settings
* message_logs

---

# JWT-Based Access

Authenticated users will receive a JWT token.

The JWT contains:

tenant_id

Policies use:

auth.jwt()

to determine which tenant owns the current request.

Example:

tenant_id = (auth.jwt() ->> 'tenant_id')::uuid

---

# Service Role Access

Backend automations require elevated privileges.

Examples:

* n8n workflows
* Scheduled fee reminders
* Lead follow-up automations
* Analytics generation

These processes use the Supabase Service Role Key.

Service Role access bypasses RLS and must never be exposed to the frontend.

---

# Security Principles

1. Deny by default.
2. Enable RLS on every tenant-owned table.
3. Filter all tenant data using tenant_id.
4. Never expose Service Role credentials publicly.
5. Validate tenant isolation through automated tests.

---

# Success Criteria

A tenant can never access data belonging to another tenant, even if:

* They know the row ID.
* They manipulate API requests.
* They attempt direct SQL queries.

Tenant isolation must be enforced by PostgreSQL itself.
