# Week 7 - Database Design and Normalization

**Student Name:** Tshegofatso Moloto  
**Course:** PLP Academy - Software Engineering  
**Assignment:** Week 7 - Database Design and Normalization  
**Database Used:** salesdb  
**Submission Date:** 17-09-2025  

---

## 📚 Overview

This assignment demonstrates the principles of **database normalization**, specifically **First Normal Form (1NF)** and **Second Normal Form (2NF)**. The goal is to restructure tables to remove redundancy, ensure data integrity, and improve database efficiency.

---

## 🛠️ Files in this Repository

- `answers.sql` – Contains all SQL queries for the assignment, including:
  - **Question 1 (1NF):** Transforming the `ProductDetail` table so that each row represents a single product per order.
  - **Question 2 (2NF):** Transforming the `OrderDetails` table by removing partial dependencies and splitting it into `Orders` and `OrderItems` tables.
  - Verification queries (`SELECT *`) to check the transformations.

---

## ⚡ How to Use

1. Open **MySQL Workbench** or your preferred SQL environment.
2. Connect to the provided **salesdb** database.
3. Open the `answers.sql` file.
4. Run the queries **step by step** to create and populate the normalized tables.
5. Use the `SELECT *` statements at the end of each section to verify the results.

---

## ✅ Notes

- Tables are created specifically for this assignment to demonstrate normalization principles.
- Comments are included in `answers.sql` to explain each step clearly.
