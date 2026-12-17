# University Management Database

A small SQLite database which tracks university departments, staff, courses, students, and grades across semesters. Built for a database assignment to structure tables cleanly and enforce data rules. 

## ER Diagram

![ER Diagram](erd.png)

## Tables & Rules 

- **departments:** Keeps track of departments and buildings, and stops you from deleting one if it's still in use.
- **instructors:** Stores names, emails and which department they belong to. 
- **courses:** Stores courses, credits (1-10), department, and instructor; if an instructor leaves, the course stays and their ID becomes empty (NULL).
- **students:** Stores student names, emails and start year. 
- **enrollments:** Links students to courses each semester and tracks grades (1.0-5.0). Stops duplicate sign-ups and deletes if a student or course is removed.

## Files in this Folder

- `UNI_PROJECT.db` - SQLite database file
- `UNI_PROJECT.sql` - SQL script with tables, sample data and indexes
- `er diagram.drawio` - draw.io diagram source
- `erd.png` - exported the image of ER diagram

## How to Use

1. Open `UNI_PROJECT.db` in DB browser for SQLite ( or RUN `UNI_PROJECT.sql` to recreate it ).
2. Run `PRAGMA foreign_keys = ON;` before testing foreign key rules.