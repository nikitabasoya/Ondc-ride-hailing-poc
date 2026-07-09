# ONDC Ride-Hailing Journey Orchestration Platform

> **A Beckn-inspired Ride-Hailing Proof of Concept** demonstrating journey orchestration, event-driven workflows, and distributed service communication using **React, Haskell, Rust, PostgreSQL, and Server-Sent Events (SSE)**.

---

## Project Overview

The ONDC Ride-Hailing Journey Orchestration Platform is a modular engineering project built to demonstrate how an ONDC/Beckn-inspired mobility ecosystem operates. Rather than implementing a traditional monolithic ride-booking application, this project models the interaction between independent services responsible for customer experience, journey orchestration, provider operations, and real-time updates.

The project focuses on clean architecture, service separation, asynchronous communication, and journey state management. It is intended as an educational and engineering demonstration project rather than a production-ready ride-hailing system.

---

# Problem Statement

Modern ride-hailing systems involve multiple independent participants communicating through asynchronous workflows. Understanding how Buyer Applications, Mobility Providers, callbacks, journey state transitions, and event-driven communication work together is difficult without a practical implementation.

This project demonstrates these concepts through a simplified yet structured ONDC-inspired platform that models the complete customer journey from ride discovery to journey completion.

---

# Solution Overview

The platform consists of four major components:

- **React Frontend** – Customer and Driver dashboards.
- **Haskell Buyer Platform (BAP)** – Journey orchestration, lifecycle management, event store, state machine, Beckn APIs, and SSE.
- **Rust Mobility Provider (BPP)** – Driver management, ride discovery, booking confirmation, and provider callbacks.
- **PostgreSQL** – Database schema, migrations, and seed data.

Together these components simulate an end-to-end ride-booking workflow while maintaining clear separation of responsibilities.

---

# High-Level Architecture

```text
Customer / Driver UI
        │
        ▼
React Frontend
        │
        ▼
Haskell Buyer Platform (BAP)
        │
 ┌──────┴────────┐
 │               │
 ▼               ▼
Journey Engine   Rust Mobility Provider
(State Machine)        │
 │                     ▼
 └──────────────► PostgreSQL
        │
        ▼
Server-Sent Events
        │
        ▼
React UI
```

---

# Technology Stack

| Technology          | Purpose                                  |
| ------------------- | ---------------------------------------- |
| React               | Customer and Driver dashboards           |
| Haskell (Scotty)    | Buyer Platform and journey orchestration |
| Rust (Axum)         | Mobility Provider APIs                   |
| PostgreSQL          | Data persistence                         |
| Server-Sent Events  | Real-time journey updates                |
| Beckn-inspired APIs | Buyer-Provider communication             |

---

# Core Features

## Customer

- Search for rides
- Receive ride offers
- Select an offer
- Confirm booking
- Track journey status in real time

## Driver

- View ride requests
- Accept rides
- Update ride status

## Buyer Platform

- Journey orchestration
- Event-driven lifecycle
- State machine
- Event store
- Beckn callback handling
- SSE streaming

## Mobility Provider

- Ride search
- Driver assignment
- Booking confirmation
- Journey status updates

---

# Repository Structure

```text
ondc-ride-hailing-poc/
│
├── customer-ui/
├── haskell-backend/
├── rust-mobility-service/
├── database/
├── docs/
├── README.md
├── LICENSE
└── .gitignore
```

### customer-ui/

React application containing customer and driver dashboards.

### haskell-backend/

Buyer Platform responsible for orchestration, lifecycle management, event processing, and Beckn APIs.

### rust-mobility-service/

Provider-side implementation handling driver operations and ride management.

### database/

Database schema, migrations, indexes, and seed scripts.

### docs/

Supporting documentation and architecture references.

---

# Journey Lifecycle

```text
Customer
   │
Search Ride
   │
Buyer Platform
   │
Mobility Provider
   │
Ride Offers
   │
Select Offer
   │
Confirm Booking
   │
Driver Assigned
   │
Journey Status Updates
   │
Journey Completed
```

---

# Getting Started

## Prerequisites

- Node.js
- Rust
- GHC / Cabal
- PostgreSQL

## Clone Repository

```bash
git clone <repository-url>
cd ondc-ride-hailing-poc
```

---

# Running the Project

## 1. Start PostgreSQL

Create the database and execute the SQL scripts in the `database` directory.

## 2. Start the Haskell Buyer Platform

```bash
cd haskell-backend
cabal run
```

## 3. Start the Rust Mobility Provider

```bash
cd rust-mobility-service
cargo run
```

## 4. Start the React Frontend

```bash
cd customer-ui
npm install
npm run dev
```

---

# API Overview

| Method | Endpoint       | Purpose               |
| ------ | -------------- | --------------------- |
| POST   | /search        | Search rides          |
| POST   | /select        | Select an offer       |
| POST   | /confirm       | Confirm booking       |
| GET    | /journeys/{id} | Retrieve journey      |
| GET    | /stream        | Real-time SSE updates |

---

# Engineering Highlights

- Modular multi-service architecture
- Separation of Buyer Platform and Provider Platform
- Event-driven journey orchestration
- Journey state machine
- Server-Sent Events for live updates
- Clean repository organization
- Database migrations and seed scripts
- Multi-language backend implementation

---

# Known Limitations

- Proof of Concept implementation
- No authentication or authorization
- No payment integration
- Local deployment only
- Simplified ONDC participant simulation

---

# Future Enhancements

- Docker support
- CI/CD pipeline
- Production logging and metrics
- Multi-provider support
- Persistent event sourcing
- Authentication and authorization

---

# Contributing

This repository is currently maintained as a technical demonstration project. Contributions, suggestions, and improvements are welcome through issues and pull requests.

---

# License

This project is released under the MIT License (or your chosen license).

---

# Author

Developed as an engineering demonstration project to explore ONDC-inspired ride-hailing architecture, distributed systems, and event-driven software design.

---

## Acknowledgements

- ONDC
- Beckn Protocol
- React
- Haskell
- Rust
- PostgreSQL
