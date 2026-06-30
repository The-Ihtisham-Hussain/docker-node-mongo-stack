# Docker Test App – Node.js + MongoDB + Mongo Express Stack

A multi-container application demonstrating a Node.js backend connected to MongoDB,
with Mongo Express as a web-based database admin UI — all orchestrated with
Docker Compose.

## Stack

- **Node.js** – application server
- **MongoDB** – database
- **Mongo Express** – web UI for managing MongoDB
- **Docker / Docker Compose** – containerization and orchestration

## Architecture

```
┌─────────────┐      ┌─────────┐      ┌───────────────┐
│  Node.js    │ ───► │ MongoDB │ ◄─── │ Mongo Express │
│  (port 5050)│      │ (27017) │      │  (port 8081)  │
└─────────────┘      └─────────┘      └───────────────┘
```

All three services run as separate containers on a shared Docker network,
defined in `compose.yaml`.

## Prerequisites

- Docker
- Docker Compose

## Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/The-Ihtisham-Hussain/docker-node-mongo-stack.git
   cd docker-node-mongo-stack
   ```

2. Create a `.env` file in the project root (see `.env.example`):
   ```
   MONGO_USER=admin
   MONGO_PASS=your_secure_password
   ```

3. Start the stack:
   ```bash
   docker compose up -d
   ```

4. Access the services:
   - App: `http://<server-ip>:5050`
	or
   - App: `http://localhost:5050`

   - Mongo Express (DB admin UI): `http://<server-ip>:8081`

5. Stop the stack:
   ```bash
   docker compose down
   ```

## Project Structure

```
docker-node-mongo-stack/
├── compose.yaml        # Multi-container orchestration
├── Dockerfile           # Node.js app image definition
├── package.json
├── package-lock.json
├── public/              # Static frontend assets
├── server.js            # Application entry point
└── README.md
```

## Notes

- Credentials are passed via environment variables, not hardcoded, to avoid
  committing secrets to version control.
- The app image (`ihtishamhussain/mynewoptimizedapp`) is built separately and pushed
  to Docker Hub; see `Dockerfile` for the build definition.

## What This Project Demonstrates

- Writing a `Dockerfile` to containerize a Node.js application
- Multi-container orchestration with Docker Compose (app, database, and
  admin tooling wired together via service names and depends_on)
- Environment-based configuration and secrets handling
- Basic database administration via Mongo Express
- Publishing a custom image to Docker Hub

