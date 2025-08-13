# Makefile for Backstage Development

# Variables
APP_DIR := backstage
DEVCONTAINER_DIR := .devcontainer

# ==============================================================================
# Dev Container Management
# ==============================================================================

.PHONY: up down logs shell

up: ## Start the dev container in detached mode
	@echo "Starting dev container..."
	@docker-compose -f $(DEVCONTAINER_DIR)/docker-compose.yml up -d

down: ## Stop and remove the dev container
	@echo "Stopping dev container..."
	@docker-compose -f $(DEVCONTAINER_DIR)/docker-compose.yml down

logs: ## Follow logs from the dev container services
	@echo "Following logs..."
	@docker-compose -f $(DEVCONTAINER_DIR)/docker-compose.yml logs -f

shell: ## Get a shell inside the running backstage-dev service
	@echo "Accessing backstage-dev container shell..."
	@docker-compose -f $(DEVCONTAINER_DIR)/docker-compose.yml exec backstage-dev /bin/bash

# ==============================================================================
# Backstage Application Management (run inside the dev container)
# ==============================================================================

.PHONY: install dev build clean test

install: ## Install dependencies for the Backstage app
	@echo "Installing dependencies in $(APP_DIR)..."
	@cd $(APP_DIR) && yarn install

dev: ## Start the Backstage frontend and backend in dev mode
	@echo "Starting Backstage in dev mode from $(APP_DIR)..."
	@cd $(APP_DIR) && yarn start

build: ## Build the Backstage app for production
	@echo "Building Backstage app in $(APP_DIR)..."
	@cd $(APP_DIR) && yarn build

clean: ## Clean all packages
	@echo "Cleaning all packages in $(APP_DIR)..."
	@cd $(APP_DIR) && yarn clean

test: ## Run all tests
	@echo "Running tests in $(APP_DIR)..."
	@cd $(APP_DIR) && yarn test

# ==============================================================================
# Database Management
# ==============================================================================

.PHONY: db-init db-reset

db-init: ## (Placeholder) Initialize the database with required schemas
	@echo "Initializing database..."
	# Add commands to initialize the database here.
	# This might involve running SQL scripts or backend commands.
	@echo "TODO: Implement database initialization."

db-reset: ## (Placeholder) Reset the database to a clean state
	@echo "Resetting database..."
	# Add commands to drop and recreate the database or tables.
	@docker-compose -f $(DEVCONTAINER_DIR)/docker-compose.yml down -v
	@docker-compose -f $(DEVCONTAINER_DIR)/docker-compose.yml up -d postgres
	@echo "Database volume has been reset."


# ==============================================================================
# GitHub Configuration
# ==============================================================================

.PHONY: github-setup

github-setup: ## (Placeholder) Configure GitHub integration
	@echo "Configuring GitHub integration..."
	@echo "Please follow the guide in docs/CONFIGURATION.md to set up the GitHub App and update app-config.yaml."
	@echo "TODO: Implement automated GitHub setup if possible."


# ==============================================================================
# Help
# ==============================================================================

.PHONY: help

help: ## Show this help message
	@echo "Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

.DEFAULT_GOAL := help
