.DEFAULT_GOAL := help

VERSION = $(shell make --no-print-directory version)

COLOR=\033[0;32m
NC=\033[0m

###### Development

.PHONY: serve
serve: ## Run the development server to preview the documentation
	@poetry run mkdocs serve

.PHONY: format
format: ## Format code
	@printf "\n${COLOR}=== Formatting codes...${NC}\n"
	@npx prettier --write .

.PHONY: test
test: test-lint test-build ## Run all tests by decreasing priority

.PHONY: test-lint
test-lint: ## Run code linting tests
	@printf "\n${COLOR}=== Running code linting tests...${NC}\n"
	@npx markdownlint-cli "./docs/**/*.md"
	@npx prettier --check .

.PHONY: test-build
test-build: ## Run build test
	@printf "\n${COLOR}=== Running build test...${NC}\n"
	@poetry run mkdocs build --clean --strict --site-dir test
	@poetry run mkdocs build \
		--clean \
		--config-file mkdocs.pdf.yml \
		--site-dir test

###### Deployment

.PHONY: build
build: clean ## Build the documentation
	@printf "\n${COLOR}=== Building the documentation...${NC}\n"
	@poetry run mkdocs build --clean
	@poetry run mkdocs build \
		--clean \
		--config-file mkdocs.pdf.yml \
		--site-dir build_pdf
	@mkdir ./public/pdf
	@mv ./build_pdf/pdf/document.pdf ./public/pdf/document.pdf
	@rm -rf ./build_pdf


###### Clean up

.PHONY: clean
clean: ## Clean temporary files and directories
	@printf "\n${COLOR}=== Cleaning temporary files and directories...${NC}\n"
	@rm -rf ./public ./test ./build_pdf

###### Additional commands

.PHONY: version
version: ## Print the current version
	@cat pyproject.toml | grep -o '\([0-9]\+\.\?\)\{3\}' | head -1

ESCAPE = 
.PHONY: help
help: ## Print this help
	@grep -E '^([a-zA-Z_-]+:.*?## .*|######* .+)$$' Makefile \
		| sed 's/######* \(.*\)/\n        $(ESCAPE)[1;31m\1$(ESCAPE)[0m/g' \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "\033[33m%-20s\033[0m %s\n", $$1, $$2}'
