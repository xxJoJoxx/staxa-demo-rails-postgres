# Staxa Demo — Rails + PostgreSQL Contact Manager

A fullstack contact manager application built with **Ruby on Rails 7** and **PostgreSQL 16**. This is a demo/starter template designed for deployment on the [Staxa PaaS platform](https://staxa.dev).

## Tech Stack

- **Framework**: Rails 7.2
- **Language**: Ruby 3.3
- **Database**: PostgreSQL 16
- **Server**: Puma
- **Views**: ERB templates with vanilla CSS

## Features

- Full CRUD for contacts (name, email, phone, notes)
- Form validation (name and email required, email format check)
- Health check endpoint at `/healthz` with database connectivity verification
- 3 sample contacts seeded on first startup
- Clean, responsive UI

## Environment Variables

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `DATABASE_URL` | Yes | — | PostgreSQL connection string |
| `PORT` | No | `3000` | Port the server listens on |
| `SECRET_KEY_BASE` | Yes (production) | — | Rails secret key for sessions/cookies |
| `RAILS_ENV` | No | `development` | Rails environment |

## Local Development

```bash
# Prerequisites: Ruby 3.3, PostgreSQL 16

bundle install
export DATABASE_URL="postgresql://postgres:postgres@localhost:5432/rails_contacts_dev"
bin/rails db:create db:migrate db:seed
bin/rails server
```

Visit http://localhost:3000

## Docker

```bash
# Build
docker build -t staxa-demo-rails-postgres .

# Run (with local PostgreSQL)
docker run \
  -e DATABASE_URL="postgresql://postgres:postgres@host.docker.internal:5432/rails_postgres" \
  -e SECRET_KEY_BASE="$(openssl rand -hex 64)" \
  -p 3000:3000 \
  staxa-demo-rails-postgres
```

## Deployment on Staxa

This app is designed for deployment on Staxa. The platform injects `DATABASE_URL` and other environment variables at runtime. Migrations and seeding run automatically on container startup via the entrypoint script.

## Endpoints

| Route | Description |
|-------|-------------|
| `GET /` | Contact list (home page) |
| `GET /contacts/new` | New contact form |
| `GET /contacts/:id` | View contact |
| `GET /contacts/:id/edit` | Edit contact form |
| `DELETE /contacts/:id` | Delete contact |
| `GET /healthz` | Health check (200 OK / 503) |
