# Infisical

This project runs a self-hosted Infisical instance with PostgreSQL and Redis
using Docker Compose. The application is exposed on port `8080` and connects
to an existing external proxy network.

## Run

1. Copy `.env.exmple` to `.env` and set the required values, including
   `PROXY_NETWORK_NAME`, `ENCRYPTION_KEY`, `AUTH_SECRET`, and the PostgreSQL
   password. Keep `.env` private; it is ignored by Git.
2. Create the external Docker network named by `PROXY_NETWORK_NAME` if it does
   not already exist:

   ```sh
   docker network create <network_name>
   ```

3. Start the containers in the background:

   ```sh
   make prod
   ```

   Or run `docker compose up -d` directly. Infisical is then available at
   `http://localhost:8080`.

Use `make down` to stop the containers while preserving data. `make destroy`
also removes the PostgreSQL and Redis volumes, permanently deleting their
stored data.
