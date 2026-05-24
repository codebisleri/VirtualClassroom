# 📚 Virtual Classroom Management System

A full-stack web application to manage online classrooms, built with the **MERN stack** (MongoDB, Express.js, React.js, Node.js).

This system includes **admin, student, and teacher dashboards**, session management, file uploads, a Queries (Q&A) forum, test management, and attendance/marks tracking.

---

## 🚀 Features

### 🛡️ Admin
- Approve/reject student and teacher registrations
- Manage classes, subjects, announcements, and tests
- View and manage all users (students and teachers)
- Monitor Queries and post overall announcements

### 👨‍🏫 Teacher
- Manage classes and add live sessions (from/to time with links)
- Upload resources (images, videos, PDFs, docs) and recorded lectures
- View and respond to student Queries
- Assign tests, update marks, and mark attendance

### 👨‍🎓 Student
- Join live sessions via provided links
- Access uploaded resources and recorded lectures
- Ask questions in the Queries section
- View upcoming tests, announcements, attendance status, and marks

---

## 🧑‍💻 Technologies Used

| Tech          | Description                          |
|---------------|--------------------------------------|
| **React**     | Frontend UI library (Vite)           |
| **Node.js**   | JavaScript runtime (backend)         |
| **Express.js**| Server-side API framework            |
| **MongoDB**   | NoSQL database (Atlas)               |
| **Axios**     | For making API requests              |
| **Multer**    | Middleware for handling file uploads |
| **Bcryptjs**  | Password hashing                     |
| **CSS**       | Responsive inline & vanilla styling  |

---

## 📁 Project Structure

```text
virtual-classroom/
├── React/
│   ├── VirtualClassRoom/      # Vite + React frontend
│   │   ├── src/
│   │   │   ├── components/    # Reusable UI components
│   │   │   ├── pages/         # Admin, Teacher, and Student dashboards
│   │   │   └── App.jsx        # Routing and main entry
│   │   └── package.json
│   └── server/                # Node + Express backend
│       ├── models/            # Mongoose schemas
│       ├── uploads/           # User-uploaded files and media
│       ├── index.js           # Server entry point & API routes
│       └── package.json
├── run.bat                    # One-click start script for Windows
└── README.md                  # Project documentation
```

---

## 🏁 Getting Started

### Prerequisites
- Node.js (v18+ recommended)
- MongoDB Atlas connection string (or local MongoDB instance)

### 🚀 Windows Quick Start
You can launch the entire stack using the provided batch file:
1. Double-click the `run.bat` file in the root directory.
2. It will automatically start both the backend server (on port 5000) and the frontend Vite server (on port 5173).

### 💻 Manual Setup

**1. Backend Setup**
```bash
cd React/server
npm install
# Ensure you have your .env file configured with MONGO_URI
npm start
```

**2. Frontend Setup**
```bash
cd React/VirtualClassRoom
npm install
npm run dev
```

---

## 📦 Core Dependencies

**Backend (`React/server`)**
- `express`, `mongoose`, `cors`, `dotenv`, `multer`, `bcryptjs`, `jsonwebtoken`

**Frontend (`React/VirtualClassRoom`)**
- `react`, `react-router-dom`, `axios`, `vite`, `react-toastify`, `recharts`

---

## 🧪 API Highlights 

| Method | Route                            | Description                           |
|--------|----------------------------------|---------------------------------------|
| POST   | `/api/users/register`            | User registration                     |
| POST   | `/api/users/login`               | Login based on role (Admin/Teacher/Student) |
| POST   | `/api/resources/upload`          | Upload multiple resource files        |
| POST   | `/api/queries`                   | Post a new query                      |
| PUT    | `/api/queries/:id`               | Answer a specific query               |
| GET    | `/api/admin/classes`             | Fetch all created classes             |
| POST   | `/api/tests/add`                 | Add a new test                        |
| POST   | `/api/attendance/mark-present`   | Mark a student's attendance           |

> ✅ **All relevant routes are protected** by **role-based access control** and ensure isolation between admins, teachers, and students.

---

## 📸 Screenshots

*(Replace with actual screenshot URLs if needed)*
![Screenshot 1](https://github.com/user-attachments/assets/188711f8-0056-4ae3-afbf-7adb300a6456)  
![Screenshot 2](https://github.com/user-attachments/assets/f6b5d2f3-7069-4799-aad1-f55a72aaed21)  
![Screenshot 3](https://github.com/user-attachments/assets/5939ebb0-d813-4599-86b1-e7e1954ad7b9)  
![Screenshot 4](https://github.com/user-attachments/assets/f6cfe0b5-e1c1-4fd0-ac4a-5e44cae3b5d7)

---

## 🧠 Key Learnings

- 🧩 Reusable and modular component design in React
- ⚙️ Clean and consistent API integration using Axios
- 🧬 Complex relational mappings with Mongoose schemas
- 📁 Handling multipart form data for media and document uploads using Multer
- 🔐 Robust role-based routing protecting dashboard views
- 🛡️ Optional chaining and error boundaries to prevent rendering crashes

---

## 🚀 Future Enhancements

- 💬 Real-time WebSockets chat for live sessions  
- 🔔 Real-time push notifications for students and teachers  
- 📊 Advanced analytical charts on the Admin Dashboard using Recharts  
