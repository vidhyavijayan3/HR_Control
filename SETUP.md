# HR Dashboard - Setup Guide

This guide will help you set up the HR Dashboard development environment.

## Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js** 20.x or higher ([Download](https://nodejs.org/))
- **npm** 10.x or higher (comes with Node.js)
- **Docker** and **Docker Compose** ([Download](https://www.docker.com/))
- **Git** ([Download](https://git-scm.com/))

## Quick Start (Docker - Recommended)

The fastest way to get started is using Docker:

### 1. Clone the Repository

```bash
git clone <repository-url>
cd hr-dashboard
```

### 2. Set Up Environment Variables

```bash
# Copy environment files
cp .env.example .env
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env
```

### 3. Configure Environment Variables

Edit the `.env` files with your configuration. For development, the default values should work fine.

### 4. Start All Services

```bash
# Start PostgreSQL, Redis, Backend, and Frontend
npm run docker:up
```

This command will:
- Start PostgreSQL database on port 5432
- Start Redis cache on port 6379
- Start Backend API on port 4000
- Start Frontend app on port 3000

### 5. Run Database Migrations

```bash
# Run migrations to create database tables
npm run db:migrate
```

### 6. (Optional) Seed Database

```bash
# Add sample data to the database
npm run db:seed
```

### 7. Access the Application

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:4000
- **API Documentation**: http://localhost:4000/api/docs

### 8. Login with Default Credentials

After seeding, you can login with:
- **Email**: admin@company.com
- **Password**: Admin@123

---

## Manual Setup (Without Docker)

If you prefer not to use Docker, follow these steps:

### 1. Install PostgreSQL

Install PostgreSQL 16.x and create a database:

```sql
CREATE DATABASE hr_dashboard;
CREATE USER hruser WITH PASSWORD 'hrpassword';
GRANT ALL PRIVILEGES ON DATABASE hr_dashboard TO hruser;
```

### 2. Install Redis

Install Redis 7.x and start the service:

```bash
# On macOS with Homebrew
brew install redis
brew services start redis

# On Ubuntu/Debian
sudo apt-get install redis-server
sudo systemctl start redis
```

### 3. Clone and Install Dependencies

```bash
git clone <repository-url>
cd hr-dashboard

# Install root dependencies
npm install

# Install backend dependencies
cd backend
npm install

# Install frontend dependencies
cd ../frontend
npm install
```

### 4. Configure Environment Variables

```bash
# From the root directory
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env
```

Edit `backend/.env`:
```env
DATABASE_URL=postgresql://hruser:hrpassword@localhost:5432/hr_dashboard
REDIS_URL=redis://localhost:6379
JWT_SECRET=your-secret-key-here
JWT_REFRESH_SECRET=your-refresh-secret-here
PORT=4000
```

Edit `frontend/.env`:
```env
VITE_API_URL=http://localhost:4000
```

### 5. Generate Prisma Client

```bash
cd backend
npx prisma generate
```

### 6. Run Database Migrations

```bash
cd backend
npm run migrate
```

### 7. (Optional) Seed Database

```bash
cd backend
npm run db:seed
```

### 8. Start Development Servers

Open two terminal windows:

**Terminal 1 - Backend:**
```bash
cd backend
npm run start:dev
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm run dev
```

Or use the convenience script from the root:
```bash
npm run dev
```

---

## Development Workflow

### Running Tests

```bash
# Run all tests
npm test

# Run backend tests only
npm run test --workspace=backend

# Run frontend tests only
npm run test --workspace=frontend

# Run tests with coverage
npm run test:coverage
```

### Linting and Formatting

```bash
# Lint all code
npm run lint

# Lint backend
cd backend && npm run lint

# Lint frontend
cd frontend && npm run lint
```

### Database Management

```bash
# Create a new migration
cd backend
npx prisma migrate dev --name your_migration_name

# Reset database (WARNING: Deletes all data)
npm run migrate:reset

# Open Prisma Studio (Database GUI)
npx prisma studio
```

### Building for Production

```bash
# Build both frontend and backend
npm run build

# Build backend only
npm run build:backend

# Build frontend only
npm run build:frontend
```

---

## Docker Commands Reference

```bash
# Start services
npm run docker:up

# Stop services
npm run docker:down

# Rebuild containers
npm run docker:build

# View logs
docker-compose logs -f

# View logs for specific service
docker-compose logs -f backend
docker-compose logs -f frontend

# Execute commands in running container
docker-compose exec backend npm run migrate
docker-compose exec backend npx prisma studio

# Remove all containers and volumes (WARNING: Deletes all data)
docker-compose down -v
```

---

## Troubleshooting

### Port Already in Use

If you get a "port already in use" error:

```bash
# Check what's using the port (example for port 3000)
# On Windows
netstat -ano | findstr :3000

# On macOS/Linux
lsof -i :3000

# Kill the process or change the port in your .env file
```

### Database Connection Issues

1. Ensure PostgreSQL is running
2. Check your DATABASE_URL in backend/.env
3. Verify database credentials
4. Try connecting with psql:
   ```bash
   psql -U hruser -d hr_dashboard -h localhost
   ```

### Redis Connection Issues

1. Ensure Redis is running:
   ```bash
   redis-cli ping
   # Should return: PONG
   ```
2. Check REDIS_URL in backend/.env

### Prisma Issues

```bash
# Regenerate Prisma Client
cd backend
npx prisma generate

# Reset and regenerate everything
npx prisma migrate reset
npx prisma generate
```

### Docker Issues

```bash
# Clean up Docker resources
docker system prune -a

# Rebuild without cache
docker-compose build --no-cache

# Check container logs
docker-compose logs backend
```

---

## IDE Setup

### VS Code (Recommended)

Install these extensions:
- ESLint
- Prettier
- Prisma
- Docker
- GitLens

### Settings

Create `.vscode/settings.json`:
```json
{
  "editor.formatOnSave": true,
  "editor.defaultFormatter": "esbenp.prettier-vscode",
  "editor.codeActionsOnSave": {
    "source.fixAll.eslint": true
  }
}
```

---

## Next Steps

1. Read the [API Documentation](http://localhost:4000/api/docs)
2. Explore the [Project Structure](README.md#project-structure)
3. Review the [Contributing Guidelines](CONTRIBUTING.md)
4. Check out the [Architecture Documentation](docs/architecture.md)

---

## Getting Help

- **Documentation**: Check the `docs/` folder
- **Issues**: Create an issue on GitHub
- **Support**: Email it-support@company.com

---

## Additional Resources

- [NestJS Documentation](https://docs.nestjs.com/)
- [React Documentation](https://react.dev/)
- [Prisma Documentation](https://www.prisma.io/docs)
- [Material-UI Documentation](https://mui.com/)
- [Docker Documentation](https://docs.docker.com/)