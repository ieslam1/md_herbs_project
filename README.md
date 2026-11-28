# MD Herbs

MD Herbs is an academic full-stack healthcare application prototype focused on herbal information and access to healthcare professionals. The project participated in the 8th Hakeem Academy Annual Competition, organized by Electronic Health Solutions (EHS), in Amman, Jordan, on August 31, 2023.

> This project is an educational software prototype, not a clinically validated medical product. It is not intended to provide medical advice or replace prescribed treatment.

## Technology Stack

| Layer | Technologies |
| --- | --- |
| Frontend | Flutter, Dart, Provider |
| Backend | Node.js, Express.js, REST APIs |
| Database | MongoDB, Mongoose |
| Authentication | JWT, bcryptjs, role-based access control |
| Middleware | Helmet, CORS, rate limiting, input validation |
| Development | Git, GitHub, npm |

## Features

The repository includes source code for:

- User and doctor registration, login, and token refresh.
- Email verification and password reset workflows.
- User profile management and doctor listing.
- Role-based access for clients, doctors, content managers, and administrators.
- Flutter screens for authentication, home, herbs, doctors, profile, and shop.
- Data models for users, herbs, articles, appointments, chats, products, orders, and reviews.

The shop is a placeholder. Several client endpoints and data models do not yet have corresponding backend routes. Payment and chat integrations are not verified as complete.

## Architecture

```text
Flutter client → Express REST API → Mongoose → MongoDB
```

## Project Structure

```text
md_herbs_project/
├── backend/
│   ├── .env.example
│   ├── package.json
│   ├── server.js
│   └── src/
│       ├── config/
│       ├── controllers/
│       ├── middleware/
│       ├── models/
│       ├── routes/
│       └── services/
├── frontend/
│   ├── lib/
│   ├── test/
│   └── pubspec.yaml
└── .gitignore
```

## Local Development

Prerequisites: Node.js 18 or newer, npm, MongoDB, and a Flutter SDK compatible with the project's dependencies and Dart constraint (`^3.5.3`).

```bash
git clone https://github.com/ieslam1/md_herbs_project.git
cd md_herbs_project/backend
npm ci
cp .env.example .env
```

Configure the local `.env` file with your MongoDB connection and two distinct strong random JWT secrets. Configure email credentials if testing email workflows. Never commit `.env` to Git.

Start MongoDB, then run the server from the backend directory:

```bash
node server.js
```

Health check: `http://localhost:5000/health`. The direct Node command avoids machine-specific paths in the existing npm scripts.

From the repository root, prepare the Flutter client:

```bash
cd frontend
flutter pub get
flutter run -d chrome --web-port 3000
```

The API configuration defaults to `http://localhost:5000/api`. Adjust it for your target device. Restore the missing asset directories referenced in `pubspec.yaml` or update the manifest as appropriate before building. These instructions have not been tested end-to-end.

## API Overview

| Method | Endpoint | Purpose |
| --- | --- | --- |
| GET | /health | Server health check |
| POST | /api/auth/register | User registration |
| POST | /api/auth/register/doctor | Doctor registration |
| POST | /api/auth/login | Login |
| POST | /api/auth/refresh-token | Refresh token |
| POST | /api/auth/forgot-password | Request password reset |
| GET | /api/users/doctors | List doctors |
| GET | /api/users/profile | Retrieve user profile |
| PUT | /api/users/profile | Update user profile |

Protected endpoints require a valid Bearer token.

## Project Status

Academic prototype under development. Remaining work includes restoring frontend assets, making npm scripts portable, completing outstanding API modules, adding automated tests, verifying the local build, and reviewing security and privacy before any real-world deployment.

## Competition Participation

8th Hakeem Academy Annual Competition — Electronic Health Solutions (EHS), August 2023.

[Participation certificate and project post](https://www.linkedin.com/posts/eslam-badawi-366782261_a-beautiful-experience-that-benefited-from-activity-7103386179030413312-H7Hk)

## Repository Owner

[Eslam Badawi](https://github.com/ieslam1)
