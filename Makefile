-include .env
export

.PHONY: setup up down ps logs clean dev test lint

setup: ## Prepara el entorno local por primera vez
	@test -f .env || cp .env.example .env
	@mise install
	npm ci

up: ## Levanta los contenedores definidos en COMPOSE_PROFILES
	docker compose up -d

down: ## Detiene los contenedores conservando los datos
	docker compose down

ps: ## Muestra el estado de los servicios activos
	docker compose ps

logs: ## Sigue los logs de los contenedores
	docker compose logs -f

clean: ## Elimina contenedores y volumenes de datos locales
	docker compose down -v

dev: ## Inicia el servidor NetJS en modo desarrollo con recarga automatica
	npm run start:dev

test: ## Ejecuta la suite de pruebas unitarias
	npm test

lint: ## Ejecuta ESLint sobre el codigo TypeScript
	npm run lint
