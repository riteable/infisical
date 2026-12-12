# Include environment variables, if needed.
# include .env

# In order to set the commit hash as an image version,
# you can use the following command to get the short commit hash from git.
# COMMIT := $$(git rev-parse --short HEAD)

dev:
	docker compose -f compose.yml up --build

up:
	docker compose -f compose.yml up -d --build

prod:
	docker compose -f compose.yml up -d --build

deploy:
	prod
	docker compose -f compose.yml restart

down:
	docker compose down

destroy:
	docker compose down --volumes --remove-orphans