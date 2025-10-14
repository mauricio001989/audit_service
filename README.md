# 🧭 DOUBLE V PARTNERS NYX API
![Ruby](https://img.shields.io/badge/ruby-3.2.2-red)
![Rails](https://img.shields.io/badge/rails-8.0.2-green)
![CI](https://github.com/mauricio001989/user_api/actions/workflows/ci.yml/badge.svg?branch=main)
![RSpec](https://img.shields.io/badge/tests-passing-brightgreen)
[![Coverage Status](https://codecov.io/gh/mauricio001989/user_api/branch/main/graph/badge.svg)](https://codecov.io/gh/mauricio001989/user_api)

Audit service API is a **technical test backend** built with **Ruby on Rails**.  
It manages invoices through a clean RESTful architecture.

# 📝 General Context
FactuMarket S.A. has grown rapidly and needs to modernize its electronic invoicing system. Currently, the process is manual and monolithic, which causes delays in issuing invoices, lack of audit control, and difficulties in complying with the tax authority regulations.

To modernize FactuMarket's electronic invoicing system, three microservices were implemented:

`customer_service:` manages all customer information and validations.  
`invoice_service:` handles invoice creation, validation, and storage.  
`audit_service:` receives events to log all relevant actions for auditing and compliance.

The workflow works like this:
```bash
* When invoice_service receives a request to create an invoice, 
it checks the customer_id through the SDK gem, which connects to customer_service.

If the customer_id is valid, the invoice is stored in invoice_service.
Once the invoice is saved, invoice_service emits an event to audit_service to log the action.

This setup ensures separation of concerns, event-driven communication, and compliance with tax regulations.
```
<details>
  <summary>👉 🗄️ Flowchart</summary>
  ⚠️  This solution was built with SQL(sqlite3) for Customer Service and Invoyce_service, and audit was build with MongoDB.

  ![Flowchart](./docs/flowchart.png)
</details>

---

## ⚙️ Setup

Clone the repository and install all dependencies:

```bash
bundle install
rails db:create db:migrate
```

Copy the environment configuration file:

```bash
cp .env.example .env
```

Run the complete test suite:

```bash
rspec
```

Or generate the Swagger documentation from the RSpec tests:
```bash
RAILS_ENV=test bin/rails rswag:specs:swaggerize
```

Run the complete services suite:

```bash
invoice_service: rails s -p 3001 (Swagger: http://localhost:3001/api-docs/index.html)
customer_service: rails s -p 3000
audit_service: rails s -p 4000 and -> (chmod +x bin/workers) -> bin/workers

RabbitMQ-Docker-Image: docker run -d --hostname my-rabbit --name rabbit -p 15672:15672 -p 5672:5672 rabbitmq:3-management
```

## 🧩 Features Overview

Customer API provides endpoints that simulate the core operations of a small business platform:


<details>
  <summary>👉 👤 Customer (INDEX, CREATE and SHOW) </summary>  

  * **Index:** `http://localhost:3000/api/v1/customers` 
  * **Create:** `http://localhost:3000/api/v1/customers`
  * **Show:** `http://localhost:3000/api/v1/customers/:id`

  **Index:**
  ```bash
  curl --location 'http://localhost:3000/api/v1/customers'
```

  **Create:**
  ```bash
  curl --location 'http://localhost:3000/api/v1/customers' \
  --data-raw '{
    "name": "juan",
    "identification": "12345",
    "email": "mauro@hhh.com",
    "address": "medellin"
  }'
```

  **Show:**
  ```bash
  curl --location 'http://localhost:3000/api/v1/customers/:id'
```
</details>
