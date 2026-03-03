# Ministry Digital Cultural Platform PoC

## Overview
A full-stack Proof of Concept using NestJS + PostgreSQL + Prisma backend and Flutter frontend with JWT auth, RBAC, events, AI mock assistant, dashboard analytics, and notification simulation.

## Backend Setup
1. `cd backend`
2. `cp .env.example .env`
3. `npm install`
4. `docker-compose -f ../docker-compose.yml up -d`
5. `npx prisma migrate dev --name init`
6. `npm run prisma:seed`
7. `npm run start:dev`
8. Open Swagger at `http://localhost:3000/api/docs`

## Frontend Setup
1. `cd frontend`
2. `flutter pub get`
3. `flutter run`

## Default Credentials
- Admin: `admin@culture.gov` / `Admin@123`
- User: `user@culture.gov` / `User@123`
