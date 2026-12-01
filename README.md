# Hello Node Docker

Aplicação **Node.js + Express** que retorna um "Hello World", com **Docker** e **GitHub Actions**.

## Rodar localmente

```bash
npm install
npm start
```

Acesse http://localhost:3000

## Rodar com Docker

```bash
docker build -t hello-node .
docker run -p 3000:3000 hello-node
```

Ou com Docker Compose:

```bash
docker compose up --build
```

## GitHub Actions (CI/CD)

O workflow `.github/workflows/deploy.yml` roda a cada push na branch `main`:

1. **build-and-test** – instala dependências, faz o build da imagem Docker e testa se o container responde "Hello World from Node.js!".
2. **deploy** – publica a imagem no GitHub Container Registry (`ghcr.io/<usuario>/<repositorio>:latest`).

Para baixar e rodar a imagem publicada:

```bash
docker run -p 3000:3000 ghcr.io/<usuario>/<repositorio>:latest
```
