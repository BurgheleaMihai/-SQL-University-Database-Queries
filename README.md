# SQL University Database Queries

This repository contains a collection of SQL queries written for a university database used in database laboratory exercises.

The queries demonstrate different SQL concepts such as joins, subqueries, aggregation functions, and filtering.

## Topics Covered

The queries include examples of:

- INNER JOIN and LEFT JOIN
- subqueries
- EXISTS operator
- GROUP BY and HAVING
- aggregation functions (COUNT, SUM, AVG)
- filtering with WHERE

## Example Queries

Some examples included in this repository:

- listing students and the courses they attend
- finding students without a study contract
- retrieving courses held in rooms with more than 100 seats
- grouping professors by academic rank
- computing statistics about student scholarships

## Database Schema (simplified)

The queries are written for a simplified university database containing tables such as:

Student(sid, nume, an, cnp, bursa, media, fid)

Profesor(pid, nume, grad, fid, datan)

Facultate(fid, nume)

Curs(cid, titlu, fid, pid, sala, zi)

Sala(cods, nrlocuri, etaj)

Contract(sid, cid, nota, semestru)

## Purpose

This repository was created for educational purposes to practice SQL querying on relational databases.

