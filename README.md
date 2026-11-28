# 📚 Library Management System

**A Python-based library management application built with Streamlit, MySQL, SQLAlchemy, and the Open Library API.**

A practical project demonstrating relational database design, SQL integration, data management, REST API integration, and interactive application development.

**Developed by Zahra Ghaedian**

---

## 📌 Project Overview

The Library Management System is an interactive application designed to manage and explore library data through a user-friendly interface.

The project combines a relational MySQL database with Python and Streamlit to provide access to book records, registered members, and borrowing activities.

It also integrates the Open Library API to retrieve book information using ISBN numbers.

### Project Objectives

- Design and work with a relational database.
- Connect Python applications to MySQL using SQLAlchemy.
- Retrieve and process structured data using SQL and Pandas.
- Build an interactive application with Streamlit.
- Integrate external REST APIs.
- Apply basic error handling and secure database connection practices.

---

## 🚀 Key Features

### 📖 Library Management

The application provides access to essential library information:

- **Book Catalog:** View books stored in the library database.
- **Member Records:** Explore registered library members.
- **Loan Tracking:** View borrowing records and active loans.
- **Library Overview:** Monitor key library statistics.

### 📊 Interactive Dashboard

![Library Management System Dashboard](Screenshot%202026-11-28%20at%2018.38.06.png)


A Streamlit-based dashboard presents important library metrics:

| Metric | Description |
|---|---|
| Total Books | Number of books registered in the database |
| Total Members | Number of registered library members |
| Active Loans | Number of currently active borrowing records |

The dashboard retrieves information from the connected MySQL database, providing an overview of library activities.

### 🔍 ISBN-Based Book Lookup

The application integrates with the **Open Library API** to retrieve book metadata using ISBN numbers.

Available information includes:

- Book title
- Author
- Publisher
- Publication date
- Book cover image

**Example ISBN:**

`9780743273565`

This feature demonstrates how external API data can be integrated into a Python application.

### ⚠️ Error Handling

The application includes basic error-handling mechanisms for:

- Invalid ISBN inputs
- Missing or unavailable book information
- Incomplete API responses
- User-friendly error messages

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Python | Application logic and data processing |
| Streamlit | Interactive web application and dashboard |
| MySQL | Relational database management |
| SQL | Data retrieval and database operations |
| SQLAlchemy | Python-to-MySQL database connectivity |
| Pandas | Data manipulation and query results |
| Requests | HTTP requests to external APIs |
| Open Library API | Book metadata retrieval |
| Jupyter Notebook | Development, exploration, and database interaction |
| Git & GitHub | Version control and project documentation |

---

## 🏗️ System Architecture

The application combines three main components:

**1. Database Layer — MySQL**

Stores structured information about books, members, and borrowing activities.

**2. Application Layer — Python & SQLAlchemy**

Connects to the database, executes SQL queries, and processes results using Pandas.

**3. Presentation Layer — Streamlit**

Provides an interactive interface for exploring library records and viewing summary metrics.

An external integration with the Open Library API enables ISBN-based book information retrieval.

### Data Flow

```text
                 MySQL Database
                 ├── Books
                 ├── Persons
                 └── Loans
                        |
                        v
                 SQLAlchemy
                        |
                        v
                 Python / Pandas
                        |
                        v
                Streamlit Application
                        |
             ┌──────────┴──────────┐
             |                     |
             v                     v
      Library Dashboard       ISBN Search
                                   |
                                   v
                            Open Library API
```

---

## 🗄️ Database Design

The project uses a relational MySQL database named `sample_library`.

It contains three main tables:

### Books

Stores information about books available in the library.

### Persons (Library Members)

Stores registered library member information.

### Loans

Records book borrowing activities and supports the tracking of active loans.

The database structure allows the application to retrieve and analyze different aspects of library operations.

**Sample Data:** The SQL database export contains example records used for educational and demonstration purposes.

---

## 📂 Project Structure

```text
library-management-system/
│
├── library_app.py
│   └── Streamlit application
│
├── library_project.ipynb
│   └── Jupyter Notebook for database exploration
│
├── Dump20260606.sql
│   └── MySQL database export
│
├── requirements.txt
│   └── Python dependencies
│
└── README.md
    └── Project documentation
```

---

## ▶️ Installation and Setup

### Prerequisites

Before running the application, make sure you have:

- Python installed
- MySQL Server installed and running
- Access to a local MySQL database
- Git installed (for cloning the repository)

### 1. Clone the Repository

```bash
git clone https://github.com/zahraaghaedianroonizi/library-management-system.git
```

Navigate into the project directory:

```bash
cd library-management-system
```

### 2. Install Dependencies

Install the required Python packages:

```bash
pip install -r requirements.txt
```

### 3. Set Up the MySQL Database

Open MySQL Workbench or another MySQL client.

Import and execute the database export:

```text
Dump20260606.sql
```

The SQL file contains the database structure and sample records.

The application expects a database named:

```text
sample_library
```

### 4. Configure the Database Connection

For security reasons, the application does not store the MySQL password directly in its Python source code.

Instead, it reads the password from the environment variable:

`MYSQL_PASSWORD`

**macOS / Linux:**

Set the environment variable in the terminal:

```bash
export MYSQL_PASSWORD='your_mysql_password'
```

Replace `your_mysql_password` with your own local MySQL password.

For an additional security measure, avoid storing real passwords in source files or committing them to Git.

The application uses SQLAlchemy to establish a connection to the local MySQL server.

Default connection settings:

| Setting | Value |
|---|---|
| Database | sample_library |
| Host | localhost |
| Username | root |
| Password | MYSQL_PASSWORD environment variable |
| Database driver | PyMySQL |

### 5. Run the Streamlit Application

Start the application:

```bash
streamlit run library_app.py
```

Streamlit will display a local URL, typically:

```text
http://localhost:8501
```

Open the URL in your browser to access the application.

**Note:** The application requires a running and correctly configured MySQL database. The repository contains the source code and database export, not a hosted application or a live database service.

---

## 🔐 Security Considerations

Database credentials are not hardcoded in the current application source code.

The application uses an environment variable to retrieve the MySQL password at runtime.

The accompanying Jupyter Notebook supports password entry through `getpass` when the environment variable is unavailable.

Security practices demonstrated in this project include:

- Separating database credentials from application code
- Avoiding plaintext passwords in Git repositories
- Using environment variables for local configuration
- Keeping database authentication details outside published source files

---

## 🎯 Skills Demonstrated

This project demonstrates practical experience in:

**Database Development**
- Relational database fundamentals
- MySQL database interaction
- SQL queries and data retrieval

**Python Development**
- Python programming
- Data manipulation using Pandas
- SQLAlchemy database connectivity

**Application Development**
- Streamlit user interface development
- Interactive dashboard creation
- API integration using Requests

**Software Development Practices**
- Code organization
- Basic error handling
- Secure configuration practices
- Git and GitHub version control
- Technical documentation

---

## 💡 Project Highlights

This project brings together multiple components of a data-driven application:

- A relational database serving as the central data source
- SQL queries for retrieving structured information
- Python-based processing and application logic
- An interactive Streamlit interface
- External API integration for additional book information

It demonstrates how database development, Python programming, and application design can be combined into a practical end-to-end project.

---

## 👩‍💻 Author

**Zahra Ghaedian**

Data Analytics & AI

**Technical Skills:** Python | SQL | MySQL | Pandas | Streamlit | Power BI | Data Visualization

**GitHub:** [zahraaghaedianroonizi](https://github.com/zahraaghaedianroonizi)

---

## 📄 Project Purpose

This project was developed for educational, practical learning, and professional portfolio purposes.

It demonstrates applied skills in Python programming, database integration, data processing, and interactive application development.
