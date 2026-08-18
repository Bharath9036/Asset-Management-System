# Asset Management System

A role-based Asset Management System built using Spring Boot, Spring Security, JPA/Hibernate, MySQL, JSP and JavaScript.

## Features

### Admin
- Add, update and delete companies
- Add, update and delete company admins
- View companies and company admins

### Company Admin
- Add, update and delete assets
- View company assets
- View employee asset requests
- Approve or reject asset requests

### Employee
- Register and login
- View available assets
- Request an asset
- View requested assets
- View assigned assets
- Return an asset with a reason

## Technologies Used

- Java
- Spring Boot
- Spring MVC
- Spring Security
- JWT
- Spring Data JPA
- Hibernate
- MySQL
- JSP
- HTML
- CSS
- JavaScript
- Maven

## Authentication and Authorization

The application uses Spring Security and JWT for authentication.

Three roles are available:

- ADMIN
- COMPANY_ADMIN
- EMPLOYEE

Each role has access only to the features allowed for that role.

## Asset Workflow

Employee requests an available asset.

```text
REQUESTED
    ↓
APPROVED
    ↓
ACTIVE
    ↓
RETURNED