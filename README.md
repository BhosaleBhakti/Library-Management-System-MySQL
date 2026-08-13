# 📚 Library Management System (MySQL Database)

## 📖 Project Overview

The **Library Management System** is a database project developed using **MySQL** and managed with **phpMyAdmin**. It is designed to efficiently manage library operations by storing information about books, authors, students, librarians, issued books, returned books, and fines.

The database uses relational concepts such as **Primary Keys** and **Foreign Keys** to maintain data consistency and reduce redundancy.

---

## 🛠 Technologies Used

| Technology | Purpose |
|------------|---------|
| MySQL | Database Management System |
| phpMyAdmin | Database Administration Tool |
| SQL | Database Query Language |

---

## 📂 Database Tables

| Table Name | Description |
|------------|-------------|
| Authors | Stores author details. |
| Categories | Stores book categories such as Fiction, Science, History, etc. |
| Books | Stores book information including title, author, category, quantity, and availability. |
| Students | Stores student details who can borrow books. |
| Librarians | Stores librarian information responsible for managing the library. |
| IssueBook | Records books issued to students with issue and due dates. |
| BookReturn | Stores returned book details and return dates. |
| Fine | Stores fine information for late book returns. |

---

## ✨ Features

- Manage book records.
- Maintain author information.
- Organize books by categories.
- Store student details.
- Manage librarian records.
- Issue books to students.
- Record returned books.
- Calculate and store late return fines.
- Maintain relationships using Primary Keys and Foreign Keys.

---

## 🔗 Database Relationships

- **Authors** → **Books**
- **Categories** → **Books**
- **Students** → **IssueBook**
- **Books** → **IssueBook**
- **IssueBook** → **BookReturn**
- **BookReturn** → **Fine**
- **Librarians** → **IssueBook**

These relationships ensure data integrity and maintain consistency throughout the database.

---

## 🚀 How to Run the Project

1. Install **XAMPP**.
2. Start **Apache** and **MySQL**.
3. Open **phpMyAdmin**.
4. Create a new database named **librarydb**.
5. Import the **database.sql** file.
6. All tables and relationships will be created automatically.

---

## 📸 Screenshots

Project screenshots are available in the **screenshots/** folder.

---

## 📁 Project Structure

```
Library-Management-System/
│
├── database.sql
├── README.md
└── screenshots/
    ├── database-overview.png
    ├── authors-table.png
    ├── books-table.png
    ├── students-table.png
    ├── issuebook-table.png
    ├── bookreturn-table.png
    └── fine-table.png
```

---

## 🎯 Learning Outcomes

- Database Design
- SQL Query Writing
- Table Relationships
- Primary Keys & Foreign Keys
- Data Normalization
- Database Management using phpMyAdmin

---

## 👩‍💻 Author

**Bhakti Dattatray Bhosale**

BCS Graduate | MCA Student

GitHub: https://github.com/BhosaleBhakti

---

## 📄 License

This project is created for educational and learning purposes.