# Invisor Database

A relational database designed for **Invisor**, a conceptual content management platform that allows users to organise content ideas, interests, social media platforms and subscription information.

Developed as part of a university group database project at Dublin City University.

## Technologies

- SQL
- MySQL / MariaDB
- phpMyAdmin
- Relational Database Design
- Database Normalisation (3NF)

## Database Features

The database consists of 10 interconnected tables supporting:

- User accounts
- Content ideas
- Content niches
- Social media platforms
- Subscription plans and subscriptions
- Payment records
- User interests
- Many-to-many relationships using junction tables
- Primary and foreign key constraints

## Entity Relationship Diagram

![Invisor Database ERD](invisor_erd.png)

## SQL Queries

The project includes SQL queries for analysing the stored data, including:

- Identifying top users by total spending
- Calculating revenue by subscription plan
- Finding users with active subscriptions
- Identifying users without subscriptions
- Analysing content ideas by platform and niche
- Calculating user and payment activity

## My Contribution

I contributed to the design and implementation of the relational database, including database structure, table relationships, normalisation and SQL implementation using phpMyAdmin.

## Database File

The complete database schema and sample data are available in:

`invisor_database.sql`
