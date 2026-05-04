# Acquamare API

API Ruby on Rails em modo API-only para o e-commerce Acquamare.

## Endpoints principais

- `GET /api/v1/health`
- `GET /api/v1/categories`
- `GET /api/v1/products?featured=true`
- `GET /api/v1/products/:slug`
- `POST /api/v1/cart`
- `GET /api/v1/cart` com header `X-Cart-Token`
- `POST /api/v1/cart/items`
- `PATCH /api/v1/cart/items/:id`
- `DELETE /api/v1/cart/items/:id`
- `POST /api/v1/cart/checkout`
- `GET /api/v1/orders/:number`

## Exemplo de adicionar item ao carrinho

```bash
curl -X POST http://localhost:3000/api/v1/cart/items \
  -H "Content-Type: application/json" \
  -H "X-Cart-Token: SEU_TOKEN" \
  -d '{"variant_id":1,"quantity":1}'
```

## Variáveis

- `DATABASE_URL`
- `REDIS_URL`
- `FRONTEND_URL`
- `RAILS_MASTER_KEY`
