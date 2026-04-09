# 🎯 Getting Started - E.H.C Logistics Platform

## ⚡ Quick Start (2 Minutes)

### For Windows Users:

1. **Double-click this file:**
   ```
   START_ALL.bat
   ```

2. **Wait 30-60 seconds**

3. **Frontend opens automatically at:**
   ```
   http://localhost:3000
   ```

4. **Create an account and login!**

---

## 📖 Detailed Instructions

### 1. Verify MySQL is Running

**WAMP64 Users:**
- Open WAMP64 Control Panel
- Click "Start All Services"
- Wait for all to turn green

**XAMPP Users:**
- Open XAMPP Control Panel
- Start Apache + MySQL

**Manual MySQL:**
```bash
mysql -u root -p -e "SELECT 1;"
```

### 2. Open Command Prompt/Terminal

**Windows:** Press `Windows Key + R`, type `cmd`, press Enter

### 3. Navigate to Project Directory

```bash
cd "C:\wamp64\www\E.H.C Logistics delivery system"
```

### 4. Create Database (One Time Only)

```bash
mysql -u root -e "CREATE DATABASE IF NOT EXISTS logistics_platform;"
```

### 5. Start Backend (Keep this window open)

```bash
cd backend
npm start
```

**Wait for:**
```
Database connected successfully
Database synced
═══════════════════════════════════════════
  Logistics Platform API Server
═══════════════════════════════════════════
  Environment: development
  Port: 5000
  API Base: http://localhost:5000/api/v1
═══════════════════════════════════════════
```

✅ **Backend is ready!**

### 6. Open ANOTHER Command Prompt/Terminal

**DO NOT close the first one!**

Press `Windows Key + R`, type `cmd`, press Enter (new window)

### 7. Start Frontend

```bash
cd "C:\wamp64\www\E.H.C Logistics delivery system\frontend"
npm start
```

**Wait for:**
```
Compiled successfully!

You can now view frontend in the browser.
http://localhost:3000/
```

✅ **Frontend is ready!**

---

## 🎉 Your App is Running!

### Access the Application

**Frontend (User Interface):**
```
http://localhost:3000
```

**Backend API:**
```
http://localhost:5000/api/v1
```

---

## 👤 Create Your First User

### Via Frontend (Easiest):

1. Go to http://localhost:3000
2. Click "Register here"
3. Fill in details:
   - First Name: Admin
   - Last Name: User
   - Email: admin@example.com
   - Password: Admin123!
   - Role: SUPER_ADMIN
4. Click Register
5. You're logged in!

### Via Command Line (cURL):

```bash
curl -X POST http://localhost:5000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "Admin",
    "lastName": "User",
    "email": "admin@example.com",
    "password": "Admin123!",
    "role": "SUPER_ADMIN"
  }'
```

---

## 🧪 Test Your Setup

### 1. Test Backend API

```bash
curl http://localhost:5000/health
```

**Expected Response:**
```json
{"status":"OK","timestamp":"2026-04-07T..."}
```

### 2. Test Frontend

Open http://localhost:3000 in your browser
You should see the login page.

### 3. Register & Login

Use the credentials you created above.

---

## 🛑 To Stop the Application

### Stop Backend:
In the backend terminal window, press `Ctrl + C`

### Stop Frontend:
In the frontend terminal window, press `Ctrl + C`

### Restart:
Simply run the commands again from step 5 & 7.

---

## 📁 Project Structure

```
E.H.C Logistics delivery system/
├── backend/          ← Backend Node.js API (runs on port 5000)
├── frontend/         ← React App (runs on port 3000)
├── docs/             ← Documentation
├── README.md         ← Project overview
├── QUICK_START.md    ← This file
└── START_ALL.bat     ← One-click starter
```

---

## 🔑 Important Files

| File | Purpose |
|------|---------|
| `START_ALL.bat` | Starts everything automatically |
| `START_BACKEND.bat` | Starts just the backend |
| `START_FRONTEND.bat` | Starts just the frontend |
| `backend/.env` | Backend configuration |
| `frontend/.env` | Frontend configuration |
| `README.md` | Full project documentation |
| `docs/ARCHITECTURE.md` | Complete system design |

---

## ⚙️ Configuration (Optional)

### Change Backend Port

Edit `backend/.env`:
```
PORT=5001
```

Then restart backend.

### Change Frontend Port

In frontend terminal, run:
```bash
set PORT=3001
npm start
```

### Change Database Name

Edit `backend/.env`:
```
DB_NAME=my_custom_database
```

Then run: `mysql -u root -e "CREATE DATABASE my_custom_database;"`

---

## 🐛 Troubleshooting

### "MySQL connection failed"
- Ensure MySQL is running
- Check `.env` file has correct credentials

### "Port 5000 already in use"
- Change `PORT` in `backend/.env`
- Or kill the process using that port

### "npm: command not found"
- Install Node.js from https://nodejs.org/

### Frontend blank page
- Clear browser cache (Ctrl+Shift+Delete)
- Refresh page (Ctrl+F5)
- Check console for errors (F12)

### Database tables not created
- Tables auto-create on first backend start
- If missing, restart backend

---

## ✅ Checklist

Before running, verify:
- [ ] MySQL is installed
- [ ] Node.js 16+ is installed
- [ ] npm is installed
- [ ] MySQL is running
- [ ] You have the project files

---

## 📚 Learning Resources

1. **Quick Start**: This file (you're reading it!)
2. **Full Guide**: `README.md`
3. **Architecture**: `docs/ARCHITECTURE.md`
4. **Implementation**: `IMPLEMENTATION_CHECKLIST.md`
5. **API Docs**: `docs/ARCHITECTURE.md` → API Endpoints section

---

## 🎓 Next Steps

1. ✅ Get the app running (what you're doing now)
2. Create test shipments
3. Explore the API
4. Read the full documentation
5. Customize for your needs

---

## 💡 Pro Tips

- Keep both terminal windows visible and running
- Check terminal for error messages if something breaks
- Use Ctrl+C to stop services
- Use Ctrl+F5 to hard-refresh the browser
- Check browser console (F12) for frontend errors
- Most issues are MySQL-related - verify it's running

---

## 🎉 You're Ready!

Everything is set up and ready to go. Just follow the quick start steps above and you'll have:

✅ Backend API running on http://localhost:5000
✅ Frontend UI running on http://localhost:3000
✅ Database with all tables automatically created
✅ Full user authentication system
✅ Shipment management system
✅ Payment processing
✅ And much more!

**Happy coding! 🚀**

---

**Last Updated:** 2026-04-07  
**Platform:** E.H.C Logistics Platform  
**Status:** Ready for Development
