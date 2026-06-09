ALTER TABLE tenants ENABLE ROW LEVEL SECURITY;

ALTER TABLE branches ENABLE ROW LEVEL SECURITY;

ALTER TABLE contacts ENABLE ROW LEVEL SECURITY;

ALTER TABLE payments ENABLE ROW LEVEL SECURITY;

ALTER TABLE templates ENABLE ROW LEVEL SECURITY;

ALTER TABLE message_queue ENABLE ROW LEVEL SECURITY;

ALTER TABLE leads ENABLE ROW LEVEL SECURITY;

ALTER TABLE phonics_enrollments ENABLE ROW LEVEL SECURITY;

ALTER TABLE activity_logs ENABLE ROW LEVEL SECURITY;

ALTER TABLE tenant_settings ENABLE ROW LEVEL SECURITY;

ALTER TABLE message_logs ENABLE ROW LEVEL SECURITY;


CREATE POLICY tenant_branch_access
ON branches
FOR ALL
USING (
    tenant_id = (
        auth.jwt() ->> 'tenant_id'
    )::uuid
);

CREATE POLICY tenant_contact_access
ON contacts
FOR ALL
USING (
    tenant_id = (
        auth.jwt() ->> 'tenant_id'
    )::uuid
);

CREATE POLICY tenant_payment_access
ON payments
FOR ALL
USING (
    tenant_id = (
        auth.jwt() ->> 'tenant_id'
    )::uuid
);

CREATE POLICY tenant_template_access
ON templates
FOR ALL
USING (
    tenant_id = (
        auth.jwt() ->> 'tenant_id'
    )::uuid
);

CREATE POLICY tenant_message_queue_access
ON message_queue
FOR ALL
USING (
    tenant_id = (
        auth.jwt() ->> 'tenant_id'
    )::uuid
);

CREATE POLICY tenant_lead_access
ON leads
FOR ALL
USING (
    tenant_id = (
        auth.jwt() ->> 'tenant_id'
    )::uuid
);

CREATE POLICY tenant_enrollment_access
ON phonics_enrollments
FOR ALL
USING (
    tenant_id = (
        auth.jwt() ->> 'tenant_id'
    )::uuid
);

CREATE POLICY tenant_log_access
ON activity_logs
FOR ALL
USING (
    tenant_id = (
        auth.jwt() ->> 'tenant_id'
    )::uuid
);

CREATE POLICY tenant_settings_access
ON tenant_settings
FOR ALL
USING (
    tenant_id = (
        auth.jwt() ->> 'tenant_id'
    )::uuid
);

CREATE POLICY tenant_message_logs_access
ON message_logs
FOR ALL
USING (
    tenant_id = (
        auth.jwt() ->> 'tenant_id'
    )::uuid
);

CREATE POLICY tenant_self_access
ON tenants
FOR ALL
USING (
    id = (
        auth.jwt() ->> 'tenant_id'
    )::uuid
);