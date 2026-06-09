CREATE INDEX idx_contacts_tenant
ON contacts(tenant_id);

CREATE INDEX idx_contacts_phone
ON contacts(phone);

CREATE INDEX idx_payments_tenant
ON payments(tenant_id);

CREATE INDEX idx_payments_due_date
ON payments(due_date);

CREATE INDEX idx_payments_status
ON payments(status);

CREATE INDEX idx_leads_tenant
ON leads(tenant_id);

CREATE INDEX idx_leads_status
ON leads(status);

CREATE INDEX idx_message_queue_tenant
ON message_queue(tenant_id);

CREATE INDEX idx_message_queue_status
ON message_queue(status);

CREATE INDEX idx_templates_tenant
ON templates(tenant_id);

CREATE INDEX idx_activity_logs_tenant
ON activity_logs(tenant_id);

CREATE INDEX idx_message_logs_tenant
ON message_logs(tenant_id);