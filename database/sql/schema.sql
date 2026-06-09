-- ==========================================
-- Local Business Automation Suite
-- Database Schema
-- PostgreSQL / Supabase
-- Version: 1.0
-- ==========================================

CREATE EXTENSION IF NOT EXISTS "pgcrypto";


CREATE TYPE tenant_status AS ENUM (
    'active',
    'inactive',
    'suspended'
);

CREATE TYPE payment_status AS ENUM (
    'paid',
    'unpaid',
    'overdue'
);

CREATE TYPE lead_status AS ENUM (
    'new',
    'contacted',
    'converted',
    'lost'
);

CREATE TYPE message_status AS ENUM (
    'pending',
    'approved',
    'sent',
    'failed',
    'rejected'
);
CREATE TYPE contact_type_enum AS ENUM (
    'parent',
    'student',
    'lead',
    'member'
);

CREATE TYPE template_category AS ENUM (
    'utility',
    'marketing',
    'authentication'
);
CREATE TYPE template_status AS ENUM (
    'pending',
    'approved',
    'rejected'
);
CREATE TYPE whatsapp_message_status AS ENUM (
    'sent',
    'delivered',
    'read',
    'failed'
);

CREATE TABLE tenants (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    business_name TEXT NOT NULL,

    owner_name TEXT NOT NULL,

    email TEXT UNIQUE NOT NULL,

    whatsapp_number TEXT NOT NULL,

    status tenant_status DEFAULT 'active',

    created_at TIMESTAMPTZ DEFAULT NOW(),

    updated_at TIMESTAMPTZ DEFAULT NOW()

);

CREATE TABLE branches (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL,

    branch_name TEXT NOT NULL,

    location TEXT,

    created_at TIMESTAMPTZ DEFAULT NOW(),

    updated_at TIMESTAMPTZ DEFAULT NOW(),


    CONSTRAINT fk_branch_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES tenants(id)
        ON DELETE CASCADE,

    CONSTRAINT unique_tenant_branch
    UNIQUE (tenant_id, branch_name)    
);


CREATE TABLE contacts (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL,

    branch_id UUID,

    name TEXT NOT NULL,

    phone TEXT NOT NULL,

    email TEXT,

    contact_type contact_type_enum NOT NULL,

    opted_in BOOLEAN DEFAULT TRUE,

    created_at TIMESTAMPTZ DEFAULT NOW(),

    updated_at TIMESTAMPTZ DEFAULT NOW(),

    deleted_at TIMESTAMPTZ,

    CONSTRAINT fk_contact_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES tenants(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_contact_branch
        FOREIGN KEY (branch_id)
        REFERENCES branches(id)
        ON DELETE SET NULL,

    CONSTRAINT unique_tenant_phone
        UNIQUE (tenant_id, phone)
);

CREATE TABLE payments (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL,

    contact_id UUID NOT NULL,

    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),

    due_date DATE NOT NULL,

    status payment_status DEFAULT 'unpaid',

    paid_at TIMESTAMPTZ,

    created_at TIMESTAMPTZ DEFAULT NOW(),

    updated_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT fk_payment_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES tenants(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_payment_contact
        FOREIGN KEY (contact_id)
        REFERENCES contacts(id)
        ON DELETE CASCADE

);

CREATE TABLE templates (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL,

    template_name TEXT NOT NULL,

    meta_template_id TEXT,

    category template_category NOT NULL,

    status template_status DEFAULT 'pending',

    version INTEGER NOT NULL DEFAULT 1,

    approved_at TIMESTAMPTZ,

    created_at TIMESTAMPTZ DEFAULT NOW(),

    updated_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT fk_template_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES tenants(id)
        ON DELETE CASCADE,
    
    CONSTRAINT unique_template_version
    UNIQUE (tenant_id, template_name, version)
);

CREATE TABLE message_queue (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL,

    contact_id UUID NOT NULL,

    template_id UUID,

    message_content TEXT,

    status message_status DEFAULT 'pending',

    scheduled_at TIMESTAMPTZ,

    approved_at TIMESTAMPTZ,

    sent_at TIMESTAMPTZ,

    failure_reason TEXT,

    created_at TIMESTAMPTZ DEFAULT NOW(),

    updated_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT fk_queue_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES tenants(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_queue_contact
        FOREIGN KEY (contact_id)
        REFERENCES contacts(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_queue_template
        FOREIGN KEY (template_id)
        REFERENCES templates(id)
        ON DELETE SET NULL

);

CREATE TABLE leads (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL,

    contact_id UUID NOT NULL,

    source TEXT,

    status lead_status DEFAULT 'new',

    converted_at TIMESTAMPTZ,

    created_at TIMESTAMPTZ DEFAULT NOW(),

    updated_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT fk_lead_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES tenants(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_lead_contact
        FOREIGN KEY (contact_id)
        REFERENCES contacts(id)
        ON DELETE CASCADE

);

CREATE TABLE phonics_enrollments (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL,

    contact_id UUID NOT NULL,

    course_level TEXT NOT NULL,

    batch_timing TEXT,

    join_date DATE,

    completion_date DATE,

    created_at TIMESTAMPTZ DEFAULT NOW(),

    updated_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT fk_enrollment_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES tenants(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_enrollment_contact
        FOREIGN KEY (contact_id)
        REFERENCES contacts(id)
        ON DELETE CASCADE

);

CREATE TABLE activity_logs (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL,

    action TEXT NOT NULL,

    performed_by TEXT,

    metadata JSONB,

    created_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT fk_log_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES tenants(id)
        ON DELETE CASCADE

);

CREATE TABLE tenant_settings (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL UNIQUE,

    business_type TEXT NOT NULL,

    timezone TEXT DEFAULT 'Asia/Kolkata',

    currency TEXT DEFAULT 'INR',

    default_fee_amount DECIMAL(10,2),

    created_at TIMESTAMPTZ DEFAULT NOW(),

    updated_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT fk_settings_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES tenants(id)
        ON DELETE CASCADE

);

CREATE TABLE message_logs (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL,

    contact_id UUID NOT NULL,

    template_id UUID,

    whatsapp_message_id TEXT,

    status whatsapp_message_status,

    sent_at TIMESTAMPTZ,

    delivered_at TIMESTAMPTZ,

    read_at TIMESTAMPTZ,

    created_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT fk_msglog_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES tenants(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_msglog_contact
        FOREIGN KEY (contact_id)
        REFERENCES contacts(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_msglog_template
        FOREIGN KEY (template_id)
        REFERENCES templates(id)
        ON DELETE SET NULL

);