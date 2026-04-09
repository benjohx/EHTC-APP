# 🚀 E.H.C Logistics Platform - Quick Start Guide

## ✅ Prerequisites Checklist

Before starting, make sure you have:

- [ ] MySQL installed and running
- [ ] Node.js 16+ installed
- [ ] npm installed
- [ ] Internet connection
- [ ] 2 terminal windows (or command prompts)

---

## 📋 Option 1: Quick Start (Easiest for Windows)

### Step 1: Double-click the startup script

```
START_ALL.bat
```

This will automatically:
- Check MySQL is running
- Create the database
- Start the backend server
- Start the frontend server

**That's it!** Both will start in separate windows.

---

## 📋 Option 2: Manual Start (Step by Step)

### Step 1: Start MySQL

Make sure MySQL is running. If you have WAMP64/XAMPP, start it from the control panel.

To verify MySQL is running:
```bash
mysql -u root -p -e "SELECT 1;"
```

### Step 2: Create the Database

```bash
mysql -u root -e "CREATE DATABASE IF NOT EXISTS logistics_platform;"
```

### Step 3: Start Backend Server

**Open Terminal/Command Prompt and run:**

```bash
cd backend
npm start
```

You should see:
```
═══════════════════════════════════════════
  Logistics Platform API Server
═══════════════════════════════════════════
  Environment: development
  Port: 5000
  API Base: http://localhost:5000/api/v1
═══════════════════════════════════════════
```

✅ Backend is ready when you see this message!

### Step 4: Start Frontend Server

**Open a NEW Terminal/Command Prompt and run:**

```bash
cd frontend
npm start
```

The browser should automatically open to:
```
http://localhost:3000
```

If it doesn't open automatically, manually go to that URL.

✅ You're done!

---

## 🧪 Testing the Application

### Create a Test User

Once both services are running:

1. Go to **http://localhost:3000**
2. You should see the **Login** page
3. Click "Register here" link
4. Fill in the form:
   - First Name: `Admin`
   - Last Name: `User`
   - Email: `admin@example.com`
   - Password: `Admin123!`
   - Role: `SUPER_ADMIN`
5. Click **Register**

### Login

1. Enter credentials:
   - Email: `admin@example.com`
   - Password: `Admin123!`
2. Click **Login**
3. You'll be redirected to the **Dashboard**

✅ Success! You're logged in!

---

## 🧪 Test API Endpoints

### Option A: Using cURL (Command Line)

```bash
# 1. Register user
curl -X POST http://localhost:5000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "John",
    "lastName": "Doe",
    "email": "john@example.com",
    "password": "Password123!",
    "role": "INDEPENDENT_USER"
  }'

# 2. Login
curl -X POST http://localhost:5000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "Password123!"
  }'

# Copy the accessToken from response
# Use it in next request as: Authorization: Bearer YOUR_TOKEN

# 3. Create a Shipment
curl -X POST http://localhost:5000/api/v1/shipments \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "receiverName": "Jane Smith",
    "receiverPhone": "+250123456789",
    "receiverAddress": "123 Main St, Kigali",
    "receiverCity": "Kigali",
    "totalAmount": 50000,
    "currency": "RWF",
    "items": [{
      "commodity": "Electronics",
      "description": "Smartphone",
      "quantity": 1,
      "unit": "PIECE",
      "unitPrice": 50000
    }]
  }'

# 4. Public Tracking (no auth needed)
curl http://localhost:5000/api/v1/shipments/track/LSP-ABC123DEF456
```

### Option B: Using Postman

1. Download [Postman](https://www.postman.com/downloads/)
2. Import API collection or create requests manually
3. Set base URL to: `http://localhost:5000/api/v1`
4. Follow the curl examples above

---

## 🔍 Troubleshooting

### Error: "MySQL connection failed"

**Solution:**
1. Check MySQL is running
   - Windows: Open WAMP64/XAMPP Control Panel and start MySQL
   - Mac: `brew services start mysql`
   - Linux: `sudo service mysql start`

2. Verify MySQL is working:
   ```bash
   mysql -u root -p
   ```

3. Check `.env` file has correct credentials:
   ```
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=       (if no password)
   ```

### Error: "Port 5000 already in use"

**Solution:**
```bash
# Find process using port 5000
netstat -ano | findstr :5000

# Kill the process (Windows)
taskkill /PID <PID> /F

# Or change port in backend/.env
PORT=5001
```

### Error: "Port 3000 already in use"

**Solution:**
```bash
# Kill process using port 3000 (Windows)
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Or run on different port
set PORT=3001
npm start
```

### Frontend shows blank page

**Solution:**
1. Clear browser cache (Ctrl+Shift+Delete)
2. Refresh page (Ctrl+F5)
3. Check frontend .env has correct API URL:
   ```
   REACT_APP_API_URL=http://localhost:5000/api/v1
   ```
4. Check backend is running on port 5000

### "npm: command not found"

**Solution:**
1. Install Node.js: https://nodejs.org/
2. Restart your terminal
3. Verify installation:
   ```bash
   node --version
   npm --version
   ```

### Backend crashes on startup

**Solution:**
1. Check database exists:
   ```bash
   mysql -u root -e "SHOW DATABASES LIKE 'logistics%';"
   ```

2. Delete node_modules and reinstall:
   ```bash
   cd backend
   rm -rf node_modules package-lock.json
   npm install
   npm start
   ```

---

## 📚 Useful Links

Once running, you can access:

| URL | Purpose |
|-----|---------|
| http://localhost:3000 | Frontend App |
| http://localhost:5000/health | Backend Health Check |
| http://localhost:5000/api/v1 | API Base URL |

---

## 🔑 Default Credentials

After registration, use:
- **Email:** admin@example.com
- **Password:** Admin123!

Or create your own account through the registration page.

---

## 🎯 Next Steps

After successful startup:

1. **Explore Dashboard**: Create shipments, view tracking
2. **Test API**: Use curl or Postman to test endpoints
3. **Review Code**: Check backend/src and frontend/src
4. **Read Documentation**: See ARCHITECTURE.md for details
5. **Add Features**: Customize for your needs

---

## 💡 Tips

- Keep both terminal windows visible
- Check the terminal for error messages
- Browser console (F12) shows frontend errors
- Terminal shows backend logs
- Databases tables auto-create on first run

---

## ❓ Still Having Issues?

1. Check **TROUBLESHOOTING** section above
2. Read **README.md** for more info
3. Check **ARCHITECTURE.md** for detailed docs
4. Review error messages in terminal carefully
5. Try restarting both services

---

## ✨ Success Indicators

You'll know everything is working when you see:

**Backend Terminal:**
```
═══════════════════════════════════════════
  Logistics Platform API Server
═══════════════════════════════════════════
  Environment: development
  Port: 5000
  API Base: http://localhost:5000/api/v1
═══════════════════════════════════════════
```

**Frontend Terminal:**
```
Compiled successfully!
You can now view frontend in the browser.
http://localhost:3000/
```

**Browser:**
```
Shows login page at http://localhost:3000
```

---

## 📞 Need Help?

1. Check terminal output for error messages
2. Verify all prerequisites are installed
3. Try restarting MySQL
4. Clear npm cache: `npm cache clean --force`
5. Delete node_modules and reinstall: `npm install`

---

**Version:** 1.0  
**Date:** 2026-04-07  
**Platform:** E.H.C Logistics Platform
