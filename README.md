# 🏨 Hotel Management System (SQL Server Project)

## 📌 Description
A relational database system built using **SQL Server** for managing hotel operations. This project includes hotel details, room management, guest records, reservations, payments, and additional services with proper relationships and role-based access control.

It demonstrates database design principles, normalization, and security using SQL roles and permissions.

---

## 🧱 Database Features

### 🏨 Hotel Management
- Store hotel information (name, address, contact, email)
- Manage multiple hotels in the system

### 🛏️ Room Management
- Room details with type, rate, and status
- Link rooms with hotels using foreign keys

### 👤 Guest Management
- Store guest personal information
- Maintain contact and email details

### 📅 Reservation System
- Book rooms for guests
- Track check-in and check-out dates
- Reservation status management (confirmed/canceled)

### 💳 Payment System
- Record payments linked to reservations
- Store payment method, date, and amount

### 🧾 Service Management
- Additional hotel services (spa, laundry, etc.)
- Track service usage by guests

---

## 🔐 Security & Role Management

### 👨‍💼 Roles Created:
- `AdminRole` → Full database access
- `ReceptionistRole` → Manage reservations, payments, and service usage
- `HousekeepingRole` → Manage room status

### 🔑 Login Users:
- Admin user with full control (`db_owner`)
- Receptionist user with limited access
- Housekeeping user with room update permissions

---

## 🗄️ Database Tables

- Hotels
- Rooms
- Guests
- Reservations
- Payments
- Services
- Service_Usage

---

## 🔗 Relationships
- Hotels → Rooms (1-to-Many)
- Guests → Reservations (1-to-Many)
- Rooms → Reservations (1-to-Many)
- Reservations → Payments (1-to-1 / 1-to-Many)
- Services → Service_Usage (Many-to-Many via junction table)

---

## 🛠️ Technologies Used
- SQL Server
- T-SQL (Transact-SQL)
- Relational Database Design
- Role-Based Security

---

## 📚 Learning Outcomes
- Database schema design and normalization
- Foreign key relationships and constraints
- Role-based access control in SQL Server
- Data security and permission handling
- Real-world database modeling

---

## 🚀 How to Run

### Step 1: Open SQL Server Management Studio (SSMS)

### Step 2: Create Database
```sql
CREATE DATABASE HotelManagementSystem;
