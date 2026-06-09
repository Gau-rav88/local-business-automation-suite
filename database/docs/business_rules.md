# Business Rules

## Tenant Rules

1. Every business is a tenant.
2. Every tenant has a unique ID.
3. Tenants cannot access data belonging to other tenants.

## Branch Rules

1. A tenant can have multiple branches.
2. A branch belongs to exactly one tenant.

## Contact Rules

1. A contact belongs to exactly one tenant.
2. A contact may belong to one branch.
3. Phone numbers must be unique within a tenant.

## Payment Rules

1. A contact can have multiple payments.
2. Payment status can be:

   * paid
   * unpaid
   * overdue

## Message Rules

1. Every message belongs to a tenant.
2. Every message belongs to a contact.
3. Messages must pass through the approval queue before sending.

## Lead Rules

1. Every lead belongs to a tenant.
2. A lead may convert into a customer.

## Security Rules

1. Row Level Security must be enabled on all tables.
2. Tenants must only see their own data.
3. Cross-tenant access is forbidden.

## Audit Rules

1. All critical actions must be logged.
2. Logs must include timestamp and actor information.
