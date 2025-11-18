# 🚀 Bank Management System (JavaFX + MySQL + Google OAuth)

A complete **Bank Management Desktop Application** built using **JavaFX**, **MySQL**, and **Google OAuth 2.0**.  
Includes normal user login, Google login, registration, dashboard, transactions, balance management, and **Admin Panel** to manage users.

---

## 📌 Features

### 👤 User Features
- Register new user  
- Login with Email + Password  
- Login with Google OAuth  
- Check balance  
- Deposit & Withdraw money  
- View transaction history  

### 🛠️ Admin Features
- Admin login  
- View all users  
- Edit user details  
- Update user balance  
- Delete user  
- View all transactions  

---

## 📁 Project Structure

BankAppFX/
│
├── src/
│ ├── BankAppFX.java
│ ├── LoginController.java
│ ├── RegisterController.java
│ ├── DashboardController.java
│ ├── AdminController.java
│ ├── DBHelper.java
│ ├── User.java
│ ├── UserSession.java
│ ├── OAuthController.java
│ ├── FXMLLoaderHelper.java
│ ├── ExchangeService.java
│
├── resources/
│ ├── login.fxml
│ ├── register.fxml
│ ├── dashboard.fxml
│ ├── admin.fxml
│ ├── techy.css
│
├── lib/ # JavaFX + MySQL JARs
├── bin/ # Compiled class + FXML files
└── README.md

yaml
Copy code

---

## 🛠️ Installation & Setup

### 1️⃣ Install Requirements
- Java JDK 21+
- JavaFX SDK 25+
- MySQL Server
- MySQL Workbench (optional)

---

## 🗄️ 2️⃣ MySQL Database Setup

### Create database:
```sql
CREATE DATABASE bankdb;
USE bankdb;
Create users table:
sql
Copy code
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(100),
    role VARCHAR(20) DEFAULT 'user',
    balance DOUBLE DEFAULT 0
);
Create transactions table:
sql
Copy code
CREATE TABLE transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    userId INT,
    type VARCHAR(20),
    amount DOUBLE,
    date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
🔑 3️⃣ Google OAuth Setup
Go to https://console.cloud.google.com

Create OAuth 2.0 Client ID (Web application)

Add this redirect URI:

arduino
Copy code
http://localhost:8888
Copy the Client ID and Secret

Paste in OAuthController.java:

java
Copy code
public static final String CLIENT_ID = "YOUR_CLIENT_ID";
public static final String CLIENT_SECRET = "YOUR_SECRET";
public static final String REDIRECT_URI = "http://localhost:8888";
💻 4️⃣ Compile the Project
Run from project root:

css
Copy code
javac --module-path "javafx-sdk-25/lib" --add-modules javafx.controls,javafx.fxml -d bin src/*.java
Copy FXML files:

nginx
Copy code
copy src\*.fxml bin\
copy src\*.css bin\
▶️ 5️⃣ Run the Application
arduino
Copy code
java --module-path "javafx-sdk-25/lib" --add-modules javafx.controls,javafx.fxml -cp "bin;lib/mysql-connector-j-9.0.0.jar" src.BankAppFX
🔒 Default Admin Login
pgsql
Copy code
Email: admin@gmail.com
Password: admin123
Role: admin
To manually add admin:

sql
Copy code
INSERT INTO users(name,email,password,role,balance)
VALUES ("Admin","admin@gmail.com","admin123","admin",0);
🎨 UI Screenshots
(Add your screenshots here)

🧪 Technologies Used
Technology	Purpose
JavaFX	UI
MySQL	Database
JDBC	DB Connection
Google OAuth 2.0	Authentication
CSS	Styling
Java 21	Core Backend

🤝 Contributing
Pull requests are welcome!
For major changes, open an issue first to discuss ideas.

📜 License
This project is licensed under the MIT License.

