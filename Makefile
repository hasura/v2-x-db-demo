# Hasura Cross-DB Test Environment
# Simple commands to manage the development environment

.PHONY: help start stop restart logs auth-webhook clean setup

help: ## Show this help message
	@echo "Hasura Cross-Database Test Environment"
	@echo ""
	@echo "Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

setup: ## Initial setup - install auth webhook dependencies
	@echo "🔧 Setting up auth webhook..."
	cd auth-server && npm install
	@echo "✅ Setup complete!"

start: ## Start all services (Hasura, databases, data connector)
	@echo "🚀 Starting Hasura environment..."
	docker compose up -d
	@echo "✅ Services started!"
	@echo "🌐 Hasura Console: http://localhost:8080"
	@echo "🔐 Admin Secret: myadminsecretkey"
	@echo ""
	@echo "⚠️  Don't forget to start the auth webhook separately:"
	@echo "   make auth-webhook"

auth-webhook: ## Start the auth webhook server
	@echo "🔐 Starting auth webhook..."
	cd auth-server && ./start.sh

stop: ## Stop all services
	@echo "🛑 Stopping services..."
	docker compose down
	@echo "✅ Services stopped!"

restart: stop start ## Restart all services

logs: ## Show logs from all services
	docker-compose logs -f

clean: ## Stop services and remove all data
	@echo "🧹 Cleaning up..."
	docker-compose down -v
	@echo "✅ All data removed!"

status: ## Show status of all services
	@echo "📊 Service Status:"
	docker-compose ps
