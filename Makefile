.PHONY: help ps fresh build install assets start stop destroy tests tests-html migrate \
	migrate-fresh migrate-tests-fresh create-env

COMPOSE=docker compose
APP_SERVICE=laravel.test

help: ## Print help.
	@awk 'BEGIN {FS = ":.*##"; printf "\nUsage:\n  make \033[36m<target>\033[0m\n\nTargets:\n"} /^[a-zA-Z_-]+:.*?##/ { printf "  \033[36m%-10s\033[0m %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

ps: ## Show containers.
	@$(COMPOSE) ps

fresh: destroy start ## Destroy volumes and recreate all containers.

build: create-env ## Build all containers.
	@$(COMPOSE) build

install: build ## Install PHP and Node dependencies in the app container.
	@$(COMPOSE) run --rm --no-deps $(APP_SERVICE) composer install --no-interaction --prefer-dist
	@$(COMPOSE) run --rm --no-deps $(APP_SERVICE) npm ci
	@if grep -Eq '^APP_KEY=[[:space:]]*$$' .env; then \
		$(COMPOSE) run --rm --no-deps $(APP_SERVICE) php artisan key:generate; \
	fi

assets: install ## Build frontend assets for production.
	@$(COMPOSE) run --rm --no-deps $(APP_SERVICE) npm run production

start: install ## Install dependencies and start all containers.
	@$(COMPOSE) up -d

stop: ## Stop containers and preserve database volumes.
	@$(COMPOSE) down

destroy: ## Stop containers and remove their volumes.
	@$(COMPOSE) down --volumes --remove-orphans

tests: ## Run all tests.
	$(COMPOSE) exec -T $(APP_SERVICE) ./vendor/bin/phpunit

tests-html: ## Run tests + generate coverage.
	$(COMPOSE) exec -T $(APP_SERVICE) php -d zend_extension=xdebug.so -d xdebug.mode=coverage ./vendor/bin/phpunit --coverage-html reports

migrate: ## Run migration files.
	$(COMPOSE) exec -T $(APP_SERVICE) php artisan migrate

migrate-fresh: ## Clear database and run all migrations.
	$(COMPOSE) exec -T $(APP_SERVICE) php artisan migrate:fresh

migrate-tests-fresh: ## Clear database and run all migrations.
	$(COMPOSE) exec -T $(APP_SERVICE) php artisan --env=testing migrate:fresh

create-env: ## Copy .env.example to .env
	@if [ ! -f ".env" ]; then \
		echo "Creating .env file."; \
		cp .env.example .env; \
	fi