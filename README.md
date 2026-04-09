# E.H.C Logistics Platform

A complete, production-ready multi-company logistics platform with real-time tracking, webhook integrations, and comprehensive role-based access control.

**Built with**: Node.js + Express + Sequelize + React + TypeScript

---

## Key Features

- Multi-company SaaS platform with branch management
- 6 user roles with granular, purpose-specific permissions
- Shipment lifecycle management (PENDING → CONFIRMED → DEPARTED → IN_TRANSIT → DELIVERED)
- Automated sender information based on user profile and branch selection
- Real-time tracking system with GPS coordinates
- Payment processing with role-based payment management
- Webhook event system with automatic retry logic (up to 5 retries)
- API key authentication for external integrations
- JWT-based authentication with refresh tokens
- Public tracking endpoint (no auth required)
- Comprehensive audit trail for all operations

---

## Quick Start

### Prerequisites

```bash
Node.js 16+
MySQL 8+
npm or yarn
```

### 1. Setup Backend

```bash
cd backend
npm install
cp .env.example .env
# Edit .env with your MySQL credentials
npm start
```

Server will run on `http://localhost:5000`

### 2. Setup Frontend

```bash
cd frontend
npm install
cp .env.example .env
# Edit .env: REACT_APP_API_URL=http://localhost:5000/api/v1
npm start
```

Frontend will run on `http://localhost:3000`

### 3. Login & Use

1. Go to `http://localhost:3000/login`
2. Enter credentials
3. Access is automatically configured based on your role

---

## User Roles & Permissions

### Role Overview

| Role | Description | Scope |
|------|-------------|-------|
| **SUPER_ADMIN** | Full system administrator | All companies |
| **COMPANY_ADMIN** | Manages company operations | Own company only |
| **DISPATCH_AGENT** | Handles shipment dispatch | Own company only |
| **RECOVERY_OFFICER** | Manages payments & collections | Own company only |
| **COMPANY_AGENT** | Branch operations | Own company only |
| **INDEPENDENT_USER** | Individual customer | Own data only |

### Detailed Permission Matrix

#### SUPER_ADMIN

| Feature | Access |
|---------|--------|
| View all shipments (all companies) | Full |
| Create shipments | Yes |
| Dispatch shipments | Yes |
| Track shipments | Yes |
| Mark as delivered | Yes |
| View all payments | Yes |
| Manage payments | Yes |
| Manage users | Yes (all) |
| Manage branches | Yes (all) |
| Manage companies | Yes |
| Manage API Keys | Yes |
| Manage Webhooks | Yes |

#### COMPANY_ADMIN

| Feature | Access |
|---------|--------|
| View shipments | Own company only |
| Create shipments | Yes (select branch) |
| Dispatch shipments | Yes |
| Track shipments | Yes |
| Mark as delivered | Yes |
| View payments | Own company only |
| Manage payments | Yes |
| Manage users | Own company only |
| Manage branches | Own company only |
| Change branch status | Yes |
| Change user status | Yes |
| Manage API Keys | Yes |
| Manage Webhooks | Yes |

#### DISPATCH_AGENT

| Feature | Access |
|---------|--------|
| View shipments | Own company only |
| Create shipments | Yes |
| Dispatch shipments | Yes (with transporter assignment) |
| Track shipments | Yes |
| Mark as delivered | No |
| View payments | Own company only |
| Manage payments | No |

#### RECOVERY_OFFICER

| Feature | Access |
|---------|--------|
| View shipments | Own company only |
| Create shipments | No |
| Dispatch shipments | No |
| Track shipments | Yes |
| Mark as delivered | Yes |
| View payments | Own company only |
| Mark payment as Failed | Yes |

#### COMPANY_AGENT

| Feature | Access |
|---------|--------|
| View shipments | Own company only |
| Create shipments | Yes |
| Dispatch shipments | No |
| Track shipments | Yes |
| Receive shipments | Yes (only at assigned branch) |
| View payments | No |
| Manage payments | No |

#### INDEPENDENT_USER

| Feature | Access |
|---------|--------|
| View shipments | Own shipments only |
| Create shipments | Yes |
| Track shipments | Yes |
| View payments | Own payments only |
| Pay for shipments | Yes |
| Manage others' data | No |

---

## How It Works

### 1. Shipment Creation Flow

#### For Company Users (COMPANY_ADMIN, DISPATCH_AGENT, COMPANY_AGENT, RECOVERY_OFFICER):

1. User selects a **branch** from dropdown (auto-populated with company's active branches)
2. **Sender information auto-fills** from selected branch:
   - Sender Name (from branch name)
   - Sender Email (from branch email)
   - Sender Phone (from branch phone)
   - Sender Address (from branch address)
   - Sender Type = "BRANCH"
3. Shipment is linked to:
   - The selected branch (`departmentBranchId`)
   - The company (`companyId`)
4. Shipment is assigned to the logged-in user as sender

#### For Independent Users:

1. **Sender information auto-fills** from user profile:
   - Sender Name (from user firstName + lastName)
   - Sender Email (from user email)
   - Sender Phone (from user phone)
   - Sender Type = "INDEPENDENT_USER"
2. Shipment has no company or branch association

### 2. Branch Selection System

Company users **must select a branch** when creating shipments:

- Branch dropdown shows only **active branches** from their company
- Selecting a branch auto-populates all sender information
- User can change branch before submission
- Required field for all company roles

### 3. Payment Management by Role

| Role | Create | View | Complete | Fail |
|------|--------|------|----------|------|
| SUPER_ADMIN | Yes | All | Yes | Yes |
| COMPANY_ADMIN | Yes | Company | Yes | Yes |
| DISPATCH_AGENT | Yes | Company | Yes | No |
| RECOVERY_OFFICER | No | Company | No | Yes |
| INDEPENDENT_USER | Yes | Own only | Own only | No |

### 4. Receiving Shipments (COMPANY_AGENT)

COMPANY_AGENT can only receive shipments at their **assigned branch**:

1. Shipment must be in `DEPARTED` or `IN_TRANSIT` status
2. Shipment's `departmentBranchId` must match agent's `branchId`
3. Shipment's `companyId` must match agent's `companyId`
4. System validates all conditions before allowing delivery

---

## API Endpoints

### Authentication

```
POST   /api/v1/auth/register          Register new user
POST   /api/v1/auth/login             Login with email/password
POST   /api/v1/auth/refresh-token    Refresh access token
GET    /api/v1/auth/profile          Get current user profile
```

### Shipments

```
POST   /api/v1/shipments             Create shipment (auth required)
GET    /api/v1/shipments            List shipments (filtered by role)
GET    /api/v1/shipments/{id}       Get shipment details (access controlled)
PUT    /api/v1/shipments/{id}       Update shipment (before DEPARTED)
POST   /api/v1/shipments/{id}/confirm   Confirm shipment
POST   /api/v1/shipments/{id}/dispatch  Dispatch shipment (assign transporter)
POST   /api/v1/shipments/{id}/tracking  Update tracking
POST   /api/v1/shipments/{id}/deliver   Mark as delivered
GET    /api/v1/shipments/{id}/tracking  Get tracking history
PATCH  /api/v1/shipments/{id}/payment-status  Update payment status

# Public (no auth)
GET    /api/v1/shipments/track/{trackingNumber}
```

**Access Control by Role:**
- SUPER_ADMIN: All shipments
- Others: Filtered by companyId or senderId

### Companies & Branches

```
POST   /api/v1/companies                    Create company
GET    /api/v1/companies                    List companies
GET    /api/v1/companies/{id}               Get company
PUT    /api/v1/companies/{id}               Update company
PATCH  /api/v1/companies/{id}/status        Change status

POST   /api/v1/branches/{companyId}         Create branch
GET    /api/v1/branches/{companyId}         List branches
GET    /api/v1/branches/{companyId}/{id}    Get branch
PUT    /api/v1/branches/{companyId}/{id}    Update branch
DELETE /api/v1/branches/{companyId}/{id}     Delete branch
PATCH  /api/v1/branches/{companyId}/{id}/status  Change branch status
```

**Access Control:**
- COMPANY_ADMIN: Can only manage their own company's branches
- SUPER_ADMIN: Can manage all

### Payments

```
POST   /api/v1/payments                  Create payment
GET    /api/v1/payments                  List payments (filtered by role)
GET    /api/v1/payments/{id}             Get payment details
GET    /api/v1/payments/shipment/{id}    Get shipment payment
POST   /api/v1/payments/{id}/complete     Mark as paid
POST   /api/v1/payments/{id}/fail        Mark as failed
POST   /api/v1/payments/{id}/refund      Refund payment
```

**Access Control:**
- INDEPENDENT_USER: Own payments only (via senderId)
- Others: Filtered by companyId

### Users

```
GET    /api/v1/users                     List users
GET    /api/v1/users/{id}               Get user
POST   /api/v1/users                    Create user
PUT    /api/v1/users/{id}               Update user (including status)
GET    /api/v1/users/transporters        List transporters (for dispatch)
```

**Access Control:**
- COMPANY_ADMIN: Can only manage users in their company
- SUPER_ADMIN: Can manage all users

### API Keys & Webhooks

```
POST   /api/v1/companies/{id}/api-keys/generate   Generate API key
GET    /api/v1/companies/{id}/api-keys            List API keys
DELETE /api/v1/companies/{id}/api-keys/{keyId}    Revoke key

GET    /api/v1/webhooks/{companyId}                List webhook events
GET    /api/v1/webhooks/event/{id}                 Get event details
POST   /api/v1/webhooks/event/{id}/retry          Retry failed webhook
```

---

## Authentication

### JWT Tokens

- **Access Token**: 7 days expiry
- **Refresh Token**: 30 days expiry
- **Automatic Refresh**: Frontend automatically refreshes on 401

### API Key Authentication (for external integrations)

```javascript
// Use API key in header
curl -X POST http://localhost:5000/api/v1/shipments/api-create \
  -H "X-API-Key: lsp_your_api_key_here" \
  -H "Content-Type: application/json" \
  -d '{...}'
```

### Token Refresh Flow

```
1. Request with expired access token → 401 response
2. Frontend intercepts 401
3. Calls /auth/refresh-token with refresh token
4. Receives new access token
5. Retries original request
6. If refresh fails → redirect to login
```

---

## Shipment Lifecycle

```
PENDING (created, awaiting confirmation)
    ↓ confirm()
CONFIRMED (verified, awaiting dispatch)
    ↓ dispatch() [assign transporter]
DEPARTED (in transit, locked from editing)
    ↓ update tracking()
IN_TRANSIT (moving towards destination)
    ↓ deliver()
DELIVERED ✓ (final state)

Alternative paths:
- Any state → CANCELLED
- IN_TRANSIT → RETURNED
- Delivery can be: FULL, PARTIAL, or REJECT
```

---

## Database Schema Overview

### Core Entities

**Users**
- Authentication with role-based access
- Linked to company and optionally branch
- Roles: SUPER_ADMIN, COMPANY_ADMIN, DISPATCH_AGENT, RECOVERY_OFFICER, COMPANY_AGENT, INDEPENDENT_USER

**Companies**
- Multi-tenant support
- Has many branches
- Has many users
- Manages API keys and webhooks

**Branches**
- Belongs to company
- Used for sender information in shipments
- COMPANY_AGENT assigned to specific branch

**Shipments**
- Core business entity
- Tracks full lifecycle
- Linked to sender (user), receiver (details), company, branch
- Has many items and tracking records

**Payments**
- Linked to shipment
- Status: PENDING, COMPLETED, FAILED, REFUNDED
- Managed based on user role

---

## Security Features

- Bcrypt password hashing (salt rounds: 10)
- JWT token-based authentication
- HMAC-SHA256 webhook signatures
- API key SHA256 hashing
- Role-based access control on all endpoints
- Input validation on all endpoints
- SQL injection prevention (Sequelize ORM)
- CORS enabled (configurable)

---

## Testing

### Test Shipment Creation

```bash
# 1. Login
curl -X POST http://localhost:5000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email": "admin@example.com", "password": "SecurePass123!"}'

# 2. Use returned accessToken
TOKEN="your_access_token"

# 3. Create shipment (with branch)
curl -X POST http://localhost:5000/api/v1/shipments \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "departmentBranchId": "branch-uuid",
    "receiverName": "Jane Smith",
    "receiverPhone": "+250123456789",
    "receiverAddress": "456 Oak St",
    "receiverCity": "Kigali",
    "totalAmount": 75000,
    "currency": "RWF",
    "items": [
      {
        "commodity": "Electronics",
        "quantity": 1,
        "unit": "PIECE",
        "unitPrice": 75000
      }
    ]
  }'
```

### Test Role Access

```bash
# Login as COMPANY_ADMIN
TOKEN="company_admin_token"

# Should succeed - view own company shipments
curl -H "Authorization: Bearer $TOKEN" \
  http://localhost:5000/api/v1/shipments

# Should fail - trying to access other company
curl -H "Authorization: Bearer $TOKEN" \
  "http://localhost:5000/api/v1/shipments?companyId=other-company-uuid"
# Returns: Access denied
```

---

## Troubleshooting

### Backend won't start
```
1. Check MySQL is running
2. Verify .env file has correct DB credentials
3. Check port 5000 is not in use
4. Run: npm install
```

### API returns 401 Unauthorized
```
1. Check accessToken is in Authorization header
2. Token may have expired - use refresh token
3. Check JWT_SECRET in .env
```

### "Access denied" errors
```
1. Check your role has permission for this endpoint
2. Verify you're accessing your own company's data
3. INDEPENDENT_USER can only access own shipments/payments
```

### Webhook not delivering
```
1. Check company has webhooks enabled
2. Verify webhook URL is accessible
3. Check WebhookEvent table for errors
4. Manually retry: POST /api/v1/webhooks/event/{id}/retry
```

---

## Project Structure

```
E.H.C Logistics delivery system/
├── backend/                           # Node.js API Server
│   ├── src/
│   │   ├── config/                   # Database configuration
│   │   ├── models/                   # Sequelize models
│   │   ├── controllers/              # Request handlers
│   │   ├── services/                 # Business logic
│   │   ├── routes/                  # API endpoints
│   │   ├── middleware/               # Auth, validation
│   │   └── utils/                   # JWT, webhooks
│   └── package.json
│
├── frontend/                          # React App
│   ├── src/
│   │   ├── components/               # Reusable components
│   │   ├── pages/                   # Page components
│   │   ├── context/                 # Auth context
│   │   ├── utils/                   # API client
│   │   ├── types/                   # TypeScript types
│   │   └── styles/                  # CSS files
│   └── package.json
│
└── README.md                         # This file
```

---

## Documentation

- **docs/ARCHITECTURE.md**: Complete system design, database schema, workflows

---

## Version

**Version**: 1.0  
**Last Updated**: 2026-04-08  
**Platform**: E.H.C Logistics Platform  
**Currency**: RWF (Rwandan Franc)
