# E.H.C Logistics Platform - Complete Architecture Guide

## 🏗️ System Overview

This is a production-ready multi-company logistics platform with role-based access control, webhook integrations, and API key management.

### Key Features
- Multi-company support with branch management
- 6 distinct user roles with granular permissions
- Real-time shipment tracking
- Payment processing (RWF currency)
- Webhook event system with retry logic
- API key authentication for external integrations
- JWT-based authentication
- Comprehensive audit trail

---

## 📊 Database Schema

### Core Entities

```
Users (Authentication & Authorization)
├── id (UUID)
├── firstName, lastName, email (UNIQUE)
├── phone, password (hashed)
├── role (ENUM: SUPER_ADMIN, COMPANY_ADMIN, DISPATCH_AGENT, RECOVERY_OFFICER, COMPANY_AGENT, INDEPENDENT_USER)
├── status (ENUM: ACTIVE, INACTIVE, SUSPENDED)
├── companyId (FK) - NULL for independent users
├── branchId (FK) - NULL for company users
└── lastLogin, createdAt, updatedAt

Companies (Multi-tenant Organizations)
├── id (UUID)
├── name (UNIQUE), registrationNumber
├── email, phone, address, city, country
├── taxId, currency (default: RWF)
├── allowApiIntegration, allowWebhooks
├── logoUrl, status
└── createdAt, updatedAt

Branches (Company Locations)
├── id (UUID)
├── companyId (FK)
├── name, code, email, phone
├── address, city, country
├── latitude, longitude (geo-coordinates)
├── manager, status
└── createdAt, updatedAt

Shipments (Core Business Entity)
├── id (UUID)
├── trackingNumber (UNIQUE, indexed)
├── senderId (FK), senderType (BRANCH | INDEPENDENT_USER)
├── senderName, senderEmail, senderPhone, senderAddress
├── receiverName, receiverEmail, receiverPhone, receiverAddress, receiverCity
├── status (ENUM: PENDING, CONFIRMED, DEPARTED, IN_TRANSIT, DELIVERED, RETURNED, CANCELLED)
├── priority (ENUM: LOW, NORMAL, HIGH, URGENT)
├── totalAmount, currency, totalWeight, weightUnit
├── companyId (FK), departmentBranchId (FK)
├── transporterId (FK), vehicleId (FK)
├── deliveryType (FULL | PARTIAL | REJECT | PENDING)
├── deliveryNotes, deliveredAt, deliveredBy
├── canBeEdited (locks after DEPARTED)
├── estimatedDeliveryTime, departureTime
├── createdAt, updatedAt
└── references, insuranceAmount

ShipmentItems (Line Items)
├── id (UUID)
├── shipmentId (FK)
├── commodity, description
├── quantity, unit (PIECE, KG, etc)
├── unitPrice, totalPrice
├── weight, weightUnit, dimensions (JSON)
├── currency
└── createdAt, updatedAt

ShipmentTracking (Audit Trail)
├── id (UUID)
├── shipmentId (FK)
├── status, location
├── latitude, longitude
├── description, proofOfDelivery (JSON)
├── updatedBy (FK to Users)
└── createdAt

Payments (Financial Records)
├── id (UUID)
├── shipmentId (FK)
├── amount, currency
├── status (ENUM: PENDING, COMPLETED, FAILED, REFUNDED)
├── paymentMethod (CASH, BANK_TRANSFER, MOBILE_MONEY, CARD, OTHER)
├── transactionReference (UNIQUE)
├── paidBy (FK), paidAt, dueDate
├── notes
└── createdAt, updatedAt

ApiKeys (External Integration)
├── id (UUID)
├── companyId (FK)
├── name, keyHash (SHA256), prefix
├── status (ENUM: ACTIVE, REVOKED, EXPIRED)
├── expiresAt, lastUsedAt
├── scopes (JSON array)
├── allowedIps (JSON array - NULL = all)
└── createdAt, updatedAt

WebhookEvents (Event Audit & Delivery)
├── id (UUID)
├── companyId (FK)
├── eventType (ENUM: shipment.*, payment.*)
├── shipmentId (FK), paymentId (FK)
├── payload (JSON)
├── webhookUrl, deliveryStatus (PENDING, DELIVERED, FAILED, RETRYING)
├── deliveryAttempts, nextRetryAt
├── lastError, deliveredAt
└── createdAt, updatedAt
```

### Key Relationships

```
User → Company (many-to-one)
User → Branch (many-to-one)

Company → Branch (one-to-many)
Company → Shipment (one-to-many)
Company → ApiKey (one-to-many)
Company → WebhookEvent (one-to-many)

Branch → Shipment (one-to-many)

Shipment → ShipmentItem (one-to-many)
Shipment → ShipmentTracking (one-to-many)
Shipment → Payment (one-to-one)
Shipment → WebhookEvent (one-to-many)
Shipment → User (many-to-one, as Transporter & DeliveryOfficer)
```

---

## 🔐 Authentication & Authorization

### JWT Token Structure

```javascript
// Access Token (expires: 7 days)
{
  userId: "uuid",
  email: "user@example.com",
  role: "COMPANY_ADMIN",
  companyId: "uuid",
  iat: 1234567890,
  exp: 1234567890
}

// Refresh Token (expires: 30 days)
{
  userId: "uuid",
  email: "user@example.com",
  iat: 1234567890,
  exp: 1234567890
}
```

### Role-Based Access Control (RBAC)

```
SUPER_ADMIN
├── Manage all companies
├── Manage all users
├── View all shipments
├── System configuration
└── Can override any access control

COMPANY_ADMIN
├── Manage company profile
├── Manage branches
├── Manage company users
├── Create & manage shipments
├── View API keys
├── Configure integrations
└── Scoped to: own company only

DISPATCH_AGENT
├── Create shipments
├── Confirm & dispatch shipments
├── Update tracking
├── Manage payments
└── Scoped to: own company

RECOVERY_OFFICER
├── Receive shipments
├── Complete deliveries
├── Handle partial/rejected shipments
└── Scoped to: own company

COMPANY_AGENT
├── View company data
├── View shipments (read-only)
├── Create shipments (limited)
└── Scoped to: own company

INDEPENDENT_USER
├── Create own shipments
├── View own shipments
├── Track public shipments
└── Pay for shipments
```

### API Key Authentication

```javascript
// API Key Format: lsp_[32-byte-hex]
// Header: X-API-Key: lsp_a1b2c3d4e5f6g7h8...

// Backend Processing:
1. Extract API key from X-API-Key header
2. Hash key with SHA256
3. Look up keyHash in ApiKey table
4. Verify status = ACTIVE
5. Check expiration date
6. Validate IP whitelist (if configured)
7. Check scopes for requested operation
8. Update lastUsedAt timestamp
```

---

## 📡 API Endpoints

### Authentication
```
POST /api/v1/auth/register
POST /api/v1/auth/login
POST /api/v1/auth/refresh-token
GET /api/v1/auth/profile
POST /api/v1/auth/logout
```

### Shipments (JWT Auth)
```
POST /api/v1/shipments                    # Create
GET /api/v1/shipments                     # List
GET /api/v1/shipments/{id}               # Get details
PUT /api/v1/shipments/{id}               # Update (before DEPARTED)
POST /api/v1/shipments/{id}/confirm      # Change status to CONFIRMED
POST /api/v1/shipments/{id}/dispatch     # Change status to DEPARTED
POST /api/v1/shipments/{id}/tracking     # Add tracking update
POST /api/v1/shipments/{id}/deliver      # Mark as delivered
GET /api/v1/shipments/{id}/tracking      # Get tracking history

# Public (no auth)
GET /api/v1/shipments/track/{trackingNumber}
```

### Shipments (API Key Auth)
```
POST /api/v1/shipments/api-create         # Create with API key
GET /api/v1/shipments/api-list            # List with API key
GET /api/v1/shipments/api/{id}            # Get with API key
```

### Companies
```
POST /api/v1/companies                    # Create (SUPER_ADMIN)
GET /api/v1/companies                     # List (SUPER_ADMIN)
GET /api/v1/companies/{id}               # Get details
PUT /api/v1/companies/{id}               # Update
```

### API Keys
```
POST /api/v1/companies/{id}/api-keys/generate   # Generate new key
GET /api/v1/companies/{id}/api-keys             # List keys
DELETE /api/v1/companies/{id}/api-keys/{keyId}  # Revoke key
```

### Branches
```
POST /api/v1/branches/{companyId}
GET /api/v1/branches/{companyId}
GET /api/v1/branches/{companyId}/{id}
PUT /api/v1/branches/{companyId}/{id}
DELETE /api/v1/branches/{companyId}/{id}
```

### Payments
```
POST /api/v1/payments
GET /api/v1/payments
GET /api/v1/payments/{id}
GET /api/v1/payments/shipment/{shipmentId}
POST /api/v1/payments/{id}/complete
POST /api/v1/payments/{id}/fail
POST /api/v1/payments/{id}/refund
GET /api/v1/payments/company/{companyId}/stats
```

### Webhooks
```
GET /api/v1/webhooks/{companyId}
GET /api/v1/webhooks/event/{id}
POST /api/v1/webhooks/event/{id}/retry
```

---

## 🔗 Webhook System

### Event Types
```
shipment.created
shipment.confirmed
shipment.dispatched
shipment.in_transit
shipment.delivered
shipment.returned
shipment.cancelled
payment.created
payment.updated
payment.failed
```

### Webhook Signature Verification

```javascript
// Server generates signature:
const timestamp = Math.floor(Date.now() / 1000);
const data = `${timestamp}.${JSON.stringify(payload)}`;
const signature = HMAC-SHA256(data, WEBHOOK_SECRET);
// Headers sent: X-Webhook-Signature: sha256=<signature>

// Client verifies:
const receivedSignature = req.headers['x-webhook-signature'];
const timestamp = req.headers['x-webhook-timestamp'];
const data = `${timestamp}.${JSON.stringify(req.body)}`;
const expectedSignature = HMAC-SHA256(data, YOUR_WEBHOOK_SECRET);
const isValid = receivedSignature === expectedSignature;
```

### Retry Policy

```
Attempt 1: Immediate
Attempt 2: After 1 minute
Attempt 3: After 5 minutes
Attempt 4: After 15 minutes
Attempt 5: After 1 hour
Final: After 24 hours
Max: 5 retries total
```

### Webhook Payload Example

```json
{
  "id": "uuid",
  "trackingNumber": "LSP-ABC123DEF456",
  "status": "IN_TRANSIT",
  "sender": {
    "name": "Branch Name",
    "email": "branch@company.com",
    "phone": "+250123456789"
  },
  "receiver": {
    "name": "Receiver Name",
    "email": "receiver@email.com",
    "phone": "+250987654321"
  },
  "totalAmount": 50000,
  "currency": "RWF",
  "timestamp": "2026-04-07T16:30:00.000Z"
}
```

---

## 🚀 Shipment Lifecycle

```
PENDING (0)
  ├─ [Sender confirms] → CONFIRMED
  └─ [Cancel] → CANCELLED

CONFIRMED (1)
  ├─ [Dispatch Agent assigns] → DEPARTED (canBeEdited = false)
  └─ [Cancel] → CANCELLED

DEPARTED (2)
  ├─ [Driver updates location] → IN_TRANSIT
  └─ [Cancel] → CANCELLED

IN_TRANSIT (3)
  ├─ [Delivery officer confirms delivery] → DELIVERED
  │   ├─ Full delivery → Payment COMPLETED
  │   ├─ Partial delivery → Payment PENDING
  │   └─ Rejected → Payment FAILED
  └─ [Transporter returns] → RETURNED

DELIVERED (4) [Final - no further changes]
RETURNED (5) [Final - no further changes]
CANCELLED (6) [Final - no further changes]
```

### Rules & Constraints

1. **Immutability After Departure**: Shipment data cannot be edited once `status = DEPARTED`
2. **Single Payment**: One payment per shipment (one-to-one relationship)
3. **Tracking Audit**: All status changes recorded in ShipmentTracking
4. **Webhook Triggering**: Event triggered on each status change
5. **Delivery Type**: Can only be FULL/PARTIAL/REJECT at delivery time
6. **Currency Lock**: Currency set at creation, cannot change

---

## 🔧 Backend Architecture

### Directory Structure

```
backend/
├── src/
│   ├── config/
│   │   └── database.js          # Sequelize configuration
│   ├── models/
│   │   ├── index.js             # Model exports & associations
│   │   ├── User.js
│   │   ├── Company.js
│   │   ├── Branch.js
│   │   ├── Shipment.js
│   │   ├── ShipmentItem.js
│   │   ├── ShipmentTracking.js
│   │   ├── Payment.js
│   │   ├── ApiKey.js
│   │   └── WebhookEvent.js
│   ├── middleware/
│   │   ├── auth.js              # JWT authentication & authorization
│   │   └── apiKey.js            # API key validation
│   ├── services/
│   │   ├── AuthService.js       # Login, register, token refresh
│   │   └── ShipmentService.js   # Shipment business logic
│   ├── controllers/
│   │   ├── AuthController.js
│   │   ├── ShipmentController.js
│   │   ├── CompanyController.js
│   │   ├── BranchController.js
│   │   └── PaymentController.js
│   ├── routes/
│   │   ├── auth.js
│   │   ├── shipments.js
│   │   ├── companies.js
│   │   ├── branches.js
│   │   ├── payments.js
│   │   └── webhooks.js
│   ├── utils/
│   │   ├── jwt.js               # Token generation & verification
│   │   └── webhook.js           # Webhook signature & delivery
│   ├── migrations/              # Database migrations (optional)
│   └── index.js                 # Express app & server startup
├── package.json
├── .env.example
└── README.md
```

### Key Dependencies

```json
{
  "express": "REST API framework",
  "sequelize": "ORM for MySQL",
  "mysql2": "MySQL driver",
  "jsonwebtoken": "JWT token management",
  "bcryptjs": "Password hashing",
  "dotenv": "Environment variables",
  "cors": "Cross-Origin Resource Sharing",
  "axios": "HTTP client for webhooks",
  "body-parser": "Request body parsing",
  "crypto": "HMAC signatures (Node built-in)"
}
```

---

## 💻 Frontend Architecture

### Directory Structure

```
frontend/
├── src/
│   ├── components/
│   │   ├── PrivateRoute.tsx
│   │   ├── Navigation.tsx (to build)
│   │   └── Shipment*.tsx (to build)
│   ├── pages/
│   │   ├── Login.tsx
│   │   ├── Dashboard.tsx
│   │   ├── CreateShipment.tsx (to build)
│   │   ├── ShipmentDetail.tsx (to build)
│   │   └── PublicTracking.tsx (to build)
│   ├── context/
│   │   └── AuthContext.tsx
│   ├── services/
│   │   └── api.ts               # API client with interceptors
│   ├── utils/
│   │   └── api.ts
│   ├── hooks/                    # Custom React hooks
│   ├── styles/
│   │   ├── index.css
│   │   ├── auth.css
│   │   └── dashboard.css
│   ├── types/
│   │   └── index.ts             # TypeScript interfaces
│   ├── App.tsx
│   └── index.tsx
├── public/
├── package.json
└── .env.example
```

### React Patterns Used

1. **Context API**: Authentication state management
2. **Custom Hooks**: useAuth() for convenient auth access
3. **Route Protection**: PrivateRoute component with role checking
4. **Interceptors**: Auto-refresh tokens on 401
5. **TypeScript**: Full type safety throughout

---

## 🔄 Request/Response Flow

### Authentication Flow

```
User Input (Email + Password)
    ↓
POST /api/v1/auth/login
    ↓
AuthService.login()
    ├─ Find user by email
    ├─ Compare password
    └─ Generate JWT tokens
    ↓
Response: { user, accessToken, refreshToken }
    ↓
Frontend: Store tokens in localStorage
    ↓
Include accessToken in all subsequent requests
```

### Shipment Creation Flow

```
User submits form
    ↓
POST /api/v1/shipments
    ├─ Middleware: Verify JWT token
    └─ Middleware: Authorize role
    ↓
ShipmentController.createShipment()
    └─ ShipmentService.createShipment()
        ├─ Generate tracking number
        ├─ Determine sender type
        ├─ Create shipment record
        ├─ Create shipment items
        ├─ Create tracking record
        ├─ Create payment record
        └─ Trigger webhook
    ↓
Response: { message, data: shipment }
    ↓
Frontend: Update UI with new shipment
```

### Webhook Delivery Flow

```
Shipment status changes
    ↓
ShipmentService.dispatchShipment()
    ├─ Update shipment status
    └─ triggerShipmentWebhooks()
        ├─ Create WebhookEvent record
        └─ processWebhookDelivery() [async]
    ↓
Async background job:
    ├─ Generate signature
    ├─ POST to webhook URL
    ├─ On success: deliveryStatus = DELIVERED
    └─ On failure: Schedule retry
```

---

## 🔒 Security Considerations

### Password Security
- Bcrypt with salt rounds = 10
- Hashed before storage
- Never transmitted in responses

### API Keys
- Generated with 32 bytes of entropy
- Stored as SHA256 hash only
- Full key shown once at creation
- IP whitelisting supported
- Scope-based permissions
- Can be revoked instantly

### Webhook Security
- HMAC-SHA256 signature verification
- Timestamp-based replay attack prevention
- Exponential backoff retry strategy
- Failed attempts logged for debugging
- Event audit trail in database

### JWT Security
- Access tokens: 7-day expiry
- Refresh tokens: 30-day expiry
- Stored in localStorage (consider secure httpOnly cookies)
- Automatically refreshed on 401
- Invalidated on logout

### Data Protection
- All passwords hashed
- Sensitive data encrypted in transit (HTTPS)
- Database user with limited privileges
- Input validation on all endpoints
- SQL injection prevention via Sequelize ORM

---

## 📦 Deployment Guide

### Prerequisites

```
- Node.js 16+ 
- MySQL 8+
- npm or yarn
```

### Environment Setup

```bash
# Backend
cp backend/.env.example backend/.env
# Edit .env with your values:
# - DB_HOST, DB_USER, DB_PASSWORD
# - JWT_SECRET, WEBHOOK_SECRET
# - API_BASE_URL

# Frontend
cp frontend/.env.example frontend/.env
# Edit .env:
# - REACT_APP_API_URL=https://your-api-domain.com/api/v1
```

### Database Setup

```bash
# Create database
mysql -u root -p -e "CREATE DATABASE logistics_platform;"

# Run migrations (Sequelize auto-sync in dev mode)
# In production, use:
npm run migrate
```

### Installation & Build

```bash
# Backend
cd backend
npm install
npm start

# Frontend (new terminal)
cd frontend
npm install
npm run build
```

### Production Deployment

```bash
# Backend (using PM2)
npm install -g pm2
pm2 start src/index.js --name "logistics-api"
pm2 save

# Frontend (using Nginx or similar)
# Serve the build/ directory
```

---

## 🧪 Testing Workflow

### Create Test User

```bash
curl -X POST http://localhost:5000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "Test",
    "lastName": "User",
    "email": "test@example.com",
    "password": "secure123",
    "role": "INDEPENDENT_USER"
  }'
```

### Login & Get Token

```bash
curl -X POST http://localhost:5000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "secure123"
  }'
```

### Create Shipment

```bash
curl -X POST http://localhost:5000/api/v1/shipments \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "receiverName": "John Doe",
    "receiverPhone": "+250123456789",
    "receiverAddress": "123 Main St, Kigali",
    "receiverCity": "Kigali",
    "totalAmount": 50000,
    "currency": "RWF",
    "items": [{
      "commodity": "Documents",
      "description": "Important files",
      "quantity": 1,
      "unit": "PIECE",
      "unitPrice": 50000
    }]
  }'
```

### Public Tracking

```bash
curl http://localhost:5000/api/v1/shipments/track/LSP-ABC123DEF456
```

---

## 📈 Monitoring & Maintenance

### Key Metrics to Track

- Average shipment delivery time
- Payment success rate
- Webhook delivery success rate
- API response times
- Database connection pool usage
- Failed login attempts

### Maintenance Tasks

1. **Daily**: Check error logs, monitor webhook failures
2. **Weekly**: Review payment discrepancies, API key usage
3. **Monthly**: Database optimization, security patches
4. **Quarterly**: Performance analysis, load testing

### Logging Strategy

```javascript
// All operations should log:
- User actions (login, create, delete)
- Shipment status changes
- Payment transactions
- Webhook deliveries
- API errors and exceptions
- Database query durations
```

---

## 🚀 Future Enhancements

1. **Real-time Notifications**: WebSocket for live tracking updates
2. **Mobile App**: React Native client
3. **Analytics Dashboard**: Shipment metrics & reports
4. **Third-party Integrations**: Payment gateways (MTN, Airtel)
5. **SMS/Email Notifications**: Shipment status alerts
6. **Multi-currency Support**: Beyond RWF
7. **Advanced Reporting**: Custom exports and dashboards
8. **Risk Management**: Insurance calculation engine
9. **Driver App**: Dedicated mobile app for transporters
10. **International Shipping**: Multi-country logistics

---

## 📞 Support & Troubleshooting

### Common Issues

**Issue**: Database connection failed
```
Solution: 
- Verify MySQL is running
- Check credentials in .env
- Verify database exists
```

**Issue**: Token expired
```
Solution:
- Frontend should use refresh token automatically
- If issues, check JWT_SECRET matches
```

**Issue**: Webhook not delivering
```
Solution:
- Check WebhookEvent table for delivery_status
- Verify webhook URL is accessible
- Check lastError field for specific error
- Manually retry with POST /webhooks/event/{id}/retry
```

---

**Document Version**: 1.0  
**Last Updated**: 2026-04-07  
**Platform**: E.H.C Logistics Platform  
**Currency**: RWF (Rwandan Franc)
