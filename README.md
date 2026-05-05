# Acquamare E-commerce

Monorepo para o site e-commerce da Acquamare.

- `backend/`: API Ruby on Rails em modo API-only, com PostgreSQL e Redis.
- `frontend/`: React + Vite, pronto para deploy na Vercel.
- `docker-compose.yml`: ambiente local completo para Windows 11 + WSL.

## Rodando com Docker no WSL

```bash
docker compose up --build
```

Em outro terminal:

```bash
docker compose exec backend rails db:prepare
```

Serviços:

- API: `http://localhost:3010/api/v1`
- Site visual: `http://localhost:3010/`
- Postgres: `localhost:5433`
- Redis: `localhost:6380`

O fluxo local padrao serve o site estatico pelo Rails na porta `3010`, evitando conflito com portas de frontend de outros projetos. O app Vite em `frontend/` fica reservado para deploy ou desenvolvimento isolado e pode ser iniciado com o profile `vite` quando necessario.

## Deploy

Frontend na Vercel:

- Root directory: `frontend`
- Build command: `npm run build`
- Output directory: `dist`
- Environment variable: `VITE_API_URL=https://sua-api.com/api/v1`

Backend:

- O backend Ruby/Rails precisa de um runtime Ruby com Postgres e Redis. A Vercel não é uma boa opção para hospedar Rails API de forma tradicional; use Render, Fly.io, Railway, Heroku ou um VPS/container.
- O frontend está preparado para Vercel e aponta para a API via `VITE_API_URL`.
