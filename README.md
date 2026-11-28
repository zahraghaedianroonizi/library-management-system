# 📚 Library Management System

A Streamlit-based Library Management System built with Python, MySQL, SQLAlchemy, and the Open Library API.

Created by **Zahra Ghaedian**

---

## 🚀 Features

### 📖 Library Management
- View all books in the library
- View registered members
- Track active loans
- Display library statistics dashboard

### 📊 Dashboard Metrics
The application provides real-time statistics:

- Total Books
- Total Members
- Active Loans

### 🔍 ISBN Lookup
Search any book by ISBN using the Open Library API.

The application automatically retrieves:

- Book Title
- Author
- Publisher
- Publish Date
- Book Cover Image

### ⚠️ Error Handling
- Invalid ISBN detection
- Missing book information handling
- User-friendly error messages

---

## 🛠️ Technologies Used

- Python
- Streamlit
- MySQL
- SQLAlchemy
- Pandas
- Requests
- Open Library API

---

## 📂 Project Structure

```text
library-management-system/
│
├── library_app.py
├── library_project.ipynb
├── Dump20260606.sql
├── requirements.txt
└── README.md
```

---

## 🗄️ Database

The project uses a MySQL database containing:

### Books
Stores information about books available in the library.

### Members
Stores registered library members.

### Loans
Tracks borrowed books and active loans.

---

## 🔗 Open Library Integration

This project integrates with the Open Library API to fetch book information using ISBN numbers.

API services used:

- Book metadata lookup
- Author information lookup
- Cover image retrieval

Example ISBN:

```text
9780743273565
```

---

## ▶️ How to Run

### 1. Clone Repository

```bash
git clone https://github.com/zahraghaedianroonizi/library-management-system.git
```

### 2. Install Dependencies

```bash
pip install -r requirements.txt
```

### 3. Configure Database

Update the MySQL connection string inside:

```python
library_app.py
```

Example:

```python
connection_string = "mysql+pymysql://username:password@localhost/library_db"
```

### 4. Run Streamlit

```bash
streamlit run library_app.py
```

---

## 📸 Application Features

### Dashboard

- Total Books
- Total Members
- Active Loans

### ISBN Search

Search books by ISBN and automatically display:

- Title
- Author
- Publisher
- Publish Date
- Cover Image

---

## 🎯 Learning Objectives

This project demonstrates:

- Python Programming
- SQL Database Design
- MySQL Integration
- SQLAlchemy ORM
- REST API Consumption
- Data Retrieval and Processing
- Streamlit Application Development
- Git & GitHub Version Control

---

## 👩‍💻 Author

**Zahra Ghaedian**

Data Analytics Student

---

## 📄 License

This project was created for educational and portfolio purposes.
