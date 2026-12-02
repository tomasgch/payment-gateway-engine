-include .env
export

.PHONY: setup up down ps logs clean dev test lint

setup: ## Prepara el entorno local por primera vez
	@test -f .env || cp .env.example .env
	@mise install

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

dev: ## Inicia el servidor en modo desarrollo (personalizar por stack)
	@echo "Define el comando de desarrollo en el Makefile (ej. npm run start:dev o go run ./cmd/api)"

test: ## Ejecuta la suite de pruebas (personalizar por stack)
	@echo "Define el comando de pruebas en el Makefile (ej. npm test o go test ./...)"

lint: ## Ejecuta analisis estatico de codigo (personalziar por stack)
	@echo "Define el comando de linter en el Makefile (ej. npm run lint o golangci-lint run)"

