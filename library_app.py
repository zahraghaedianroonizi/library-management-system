import pandas as pd
import streamlit as st
import requests
from sqlalchemy import create_engine
from datetime import date, timedelta

# -----------------------------
# Database connection
# -----------------------------
# Erstellt die MySQL-Verbindung ohne fest gespeichertes Passwort.
import os
from sqlalchemy.engine import URL

db_password = os.environ["MYSQL_PASSWORD"]

connection_url = URL.create(
    "mysql+pymysql",
    username="root",
    password=db_password,
    host="localhost",
    database="sample_library"
)

engine = create_engine(connection_url)

# -----------------------------
# READ FUNCTIONS
# -----------------------------
def show_books():
    return pd.read_sql("SELECT * FROM books;", engine)


def show_persons():
    return pd.read_sql("SELECT * FROM persons;", engine)


def show_loans():
    query = """
    SELECT
        l.loan_id,
        p.first_name,
        p.last_name,
        b.book_title,
        l.start_date,
        l.due_date,
        l.return_date,
        l.loan_status
    FROM loans l
    JOIN persons p ON l.person_id = p.person_id
    JOIN books b ON l.book_id = b.book_id;
    """
    return pd.read_sql(query, engine)


def get_dashboard_stats():
    total_books = pd.read_sql("SELECT COUNT(*) AS total_books FROM books;", engine).iloc[0]["total_books"]
    total_members = pd.read_sql("SELECT COUNT(*) AS total_members FROM persons;", engine).iloc[0]["total_members"]
    active_loans = pd.read_sql(
        "SELECT COUNT(*) AS active_loans FROM loans WHERE loan_status = 'Borrowed';",
        engine
    ).iloc[0]["active_loans"]

    return total_books, total_members, active_loans


# -----------------------------
# ISBN LOOKUP FUNCTION
# -----------------------------

def fetch_author_name(author_key):
    author_url = f"https://openlibrary.org{author_key}.json"

    response = requests.get(author_url)

    if response.status_code == 200:
        author_data = response.json()
        return author_data.get("name", "Author not found")

    return "Author not found"


def fetch_book_by_isbn(isbn):
    url = f"https://openlibrary.org/isbn/{isbn}.json"

    response = requests.get(url)

    if response.status_code == 200:
        book_data = response.json()

        title = book_data.get("title", "Title not found")
        publishers = book_data.get("publishers", ["Publisher not found"])
        publish_date = book_data.get("publish_date", "Publish date not found")

        author_name = "Author not found"

        if "authors" in book_data and len(book_data["authors"]) > 0:
           author_key = book_data["authors"][0]["key"]
           author_name = fetch_author_name(author_key)

        cover_url = f"https://covers.openlibrary.org/b/isbn/{isbn}-L.jpg"

        return {
            "title": title,
            "author": author_name,
            "publisher": publishers[0],
            "publish_date": publish_date,
            "cover_url": cover_url
        }

    else:
        return None



# -----------------------------
# CREATE FUNCTIONS
# -----------------------------
def add_person(first_name, last_name, email, phone_number, notes):
    new_person = pd.DataFrame({
        "first_name": [first_name],
        "last_name": [last_name],
        "email": [email],
        "phone_number": [phone_number],
        "notes": [notes]
    })

    new_person.to_sql("persons", con=engine, if_exists="append", index=False)


def add_book(isbn, book_title):
    new_book = pd.DataFrame({
        "isbn": [isbn],
        "book_title": [book_title]
    })

    new_book.to_sql("books", con=engine, if_exists="append", index=False)


def add_loan(book_id, person_id):
    start_date = date.today()
    due_date = start_date + timedelta(days=30)

    new_loan = pd.DataFrame({
        "book_id": [book_id],
        "person_id": [person_id],
        "start_date": [start_date],
        "due_date": [due_date],
        "return_date": [None],
        "loan_status": ["Borrowed"]
    })

    new_loan.to_sql("loans", con=engine, if_exists="append", index=False)


# -----------------------------
# UPDATE FUNCTION
# -----------------------------
def return_book(loan_id):
    query = f"""
    UPDATE loans
    SET loan_status = 'Returned',
        return_date = CURDATE()
    WHERE loan_id = {loan_id};
    """

    with engine.connect() as connection:
        connection.exec_driver_sql(query)
        connection.commit()


# -----------------------------
# DELETE FUNCTION
# -----------------------------
def delete_person(person_id):
    query = f"""
    DELETE FROM persons
    WHERE person_id = {person_id};
    """

    with engine.connect() as connection:
        connection.exec_driver_sql(query)
        connection.commit()
        
def delete_book(book_id):

    query = f"""
    DELETE FROM books
    WHERE book_id = {book_id};
    """

    with engine.connect() as connection:
        connection.exec_driver_sql(query)
        connection.commit()

# -----------------------------
# STREAMLIT APP
# -----------------------------
st.title("📚 Library Management System")

st.markdown("""
A Library Management System built with Python, MySQL, and Streamlit.

Features:
- View books and members
- Add and remove books
- Borrow and return books
- Track active loans
""")

st.caption("Created by Zahra Ghaedian")
st.divider()

# -----------------------------
# DASHBOARD KPI CARDS
# -----------------------------

total_books, total_members, active_loans = get_dashboard_stats()

col1, col2, col3 = st.columns(3)

col1.metric("Total Books", total_books)
col2.metric("Total Members", total_members)
col3.metric("Active Loans", active_loans)

st.divider()

menu = st.sidebar.selectbox(
    "Choose an action",
    ["View Data", "Add Member", "Add Book", "ISBN Lookup", "Borrow Book", "Return Book", "Delete Member", "Delete Book"]
)


# -----------------------------
# VIEW DATA
# -----------------------------
if menu == "View Data":
    st.header("View Library Data")

    table_choice = st.selectbox("Select table/report", ["Books", "Members", "Loans Report"])

    if table_choice == "Books":
        st.dataframe(show_books())

    elif table_choice == "Members":
        st.dataframe(show_persons())

    elif table_choice == "Loans Report":
        st.dataframe(show_loans())


# -----------------------------
# ADD MEMBER
# -----------------------------
elif menu == "Add Member":
    st.header("Add New Member")

    first_name = st.text_input("First name")
    last_name = st.text_input("Last name")
    email = st.text_input("Email")
    phone_number = st.text_input("Phone number")
    notes = st.text_area("Notes")

    if st.button("Add Member"):
        if first_name and last_name:
            add_person(first_name, last_name, email, phone_number, notes)
            st.success("Member added successfully!")
        else:
            st.error("First name and last name are required.")


# -----------------------------
# ADD BOOK
# -----------------------------
elif menu == "Add Book":
    st.header("Add New Book")

    isbn = st.text_input("ISBN")
    book_title = st.text_input("Book title")

    if st.button("Add Book"):
        if isbn and book_title:
            add_book(isbn, book_title)
            st.success("Book added successfully!")
        else:
            st.error("ISBN and book title are required.")

# -----------------------------
# ISBN LOOKUP
# -----------------------------

elif menu == "ISBN Lookup":
    st.header("ISBN Lookup")

    isbn = st.text_input("Enter ISBN")

    if st.button("Search Book"):
        if isbn:
            book_info = fetch_book_by_isbn(isbn)

            if book_info:
                st.subheader(book_info["title"])
                st.write(f"Author: {book_info['author']}")
                st.write(f"Publisher: {book_info['publisher']}")
                st.write(f"Publish date: {book_info['publish_date']}")
                st.image(book_info["cover_url"], width=200)

            else:
                st.error("No book found. Please check the ISBN and try again.")
        else:
            st.error("Please enter an ISBN.")            


# -----------------------------
# BORROW BOOK
# -----------------------------
elif menu == "Borrow Book":
    st.header("Borrow Book")

    books = show_books()
    persons = show_persons()

    st.subheader("Available Books")
    st.dataframe(books)

    st.subheader("Members")
    st.dataframe(persons)

    book_id = st.number_input("Enter book_id", min_value=1, step=1)
    person_id = st.number_input("Enter person_id", min_value=1, step=1)

    if st.button("Borrow Book"):
        add_loan(book_id, person_id)
        st.success("Loan added successfully!")


# -----------------------------
# RETURN BOOK
# -----------------------------
elif menu == "Return Book":
    st.header("Return Book")

    loans = show_loans()
    st.dataframe(loans)

    loan_id = st.number_input("Enter loan_id to return", min_value=1, step=1)

    if st.button("Return Book"):
        return_book(loan_id)
        st.success("Book returned successfully!")


# -----------------------------
# DELETE MEMBER
# -----------------------------
elif menu == "Delete Member":
    st.header("Delete Member")

    persons = show_persons()
    st.dataframe(persons)

    person_id = st.number_input("Enter person_id to delete", min_value=1, step=1)

    if st.button("Delete Member"):
        delete_person(person_id)
        st.success("Member deleted successfully!")

 # ----------------------------
# DELETE BOOK
# ----------------------------

elif menu == "Delete Book":

    st.header("Delete Book")

    books = show_books()
    st.dataframe(books)

    book_id = st.number_input(
        "Enter book_id to delete",
        min_value=1,
        step=1
    )

    if st.button("Delete Book"):

        delete_book(book_id)

        st.success("Book deleted successfully!")       