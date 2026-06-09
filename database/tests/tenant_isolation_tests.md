# Tenant Isolation Test Plan

## Objective

Verify that Row Level Security (RLS) prevents tenants from accessing data belonging to other tenants.

---

## Test Environment

Tenant A:

* Mom's Phonics Academy

Tenant B:

* PowerFit Gym

---

## Test 1: Contact Isolation

Description:
Verify Tenant A cannot view contacts belonging to Tenant B.

Action:
Login as Tenant A.

Run:

SELECT * FROM contacts;

Expected Result:
Only contacts belonging to Tenant A are returned.

Status:
Pending

---

## Test 2: Payment Isolation

Description:
Verify Tenant A cannot view payments belonging to Tenant B.

Action:
Login as Tenant A.

Run:

SELECT * FROM payments;

Expected Result:
Only Tenant A payment records are visible.

Status:
Pending

---

## Test 3: Lead Isolation

Description:
Verify Tenant A cannot access Tenant B leads.

Action:
Login as Tenant A.

Run:

SELECT * FROM leads;

Expected Result:
Only Tenant A leads are visible.

Status:
Pending

---

## Test 4: Message Queue Isolation

Description:
Verify Tenant A cannot view pending messages belonging to Tenant B.

Action:
Login as Tenant A.

Run:

SELECT * FROM message_queue;

Expected Result:
Only Tenant A messages are visible.

Status:
Pending

---

## Test 5: Template Isolation

Description:
Verify Tenant A cannot view templates belonging to Tenant B.

Action:
Login as Tenant A.

Run:

SELECT * FROM templates;

Expected Result:
Only Tenant A templates are visible.

Status:
Pending

---

## Test 6: Direct ID Attack

Description:
Attempt to fetch a known Tenant B contact ID while logged in as Tenant A.

Action:

SELECT *
FROM contacts
WHERE id = 'TENANT_B_CONTACT_ID';

Expected Result:
No rows returned.

Status:
Pending

---

## Test 7: Branch Isolation

Description:
Verify Tenant A cannot access Tenant B branches.

Action:

SELECT * FROM branches;

Expected Result:
Only Tenant A branches are returned.

Status:
Pending

---

## Test 8: Enrollment Isolation

Description:
Verify Tenant A cannot access Tenant B enrollment records.

Action:

SELECT * FROM phonics_enrollments;

Expected Result:
Only Tenant A enrollment records are visible.

Status:
Pending
