PRECOMMIT_HOOK := .git/hooks/pre-commit
PRECOMMIT_SOURCE := ./scripts/pre-commit

BOLD   := \033[1m
CYAN   := \033[36m
GREEN  := \033[32m
YELLOW := \033[33m
RESET  := \033[0m

.PHONY: help
help:
	@printf "$(BOLD)Available targets:$(RESET)\n\n"
	@printf "  $(YELLOW)Development:$(RESET)\n"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "serve" "Launch the local Hugo server"
	@printf "\n"
	@printf "  $(YELLOW)Linting:$(RESET)\n"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "lint" "Run markdown linter"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "lint-md-dry" "Lint markdown files in content/ (dry-run)"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "lint-md-fix" "Auto-fix markdown files in content/"
	@printf "\n"
	@printf "  $(YELLOW)Git Hooks:$(RESET)\n"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "setup-hook" "Install pre-commit (lint) hook"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "remove-hook" "Remove pre-commit hook"
	@printf "\n"
	@printf "  $(YELLOW)Misc:$(RESET)\n"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "clean" "Remove generated Hugo files (public/, resources/_gen/)"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "about" "Display information about the author"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "help" "Display this help message"

# --- Development ---

.PHONY: serve
serve:
	@hugo serve --noHTTPCache --ignoreCache

# --- Linting ---

.PHONY: lint
lint: lint-md-dry

.PHONY: lint-md-dry
lint-md-dry:
	@echo "Linting Markdown files..."
	@if command -v markdownlint-cli2 >/dev/null 2>&1; then \
		markdownlint-cli2 "content/**/*.md"; \
	else \
		npx --yes markdownlint-cli2 "content/**/*.md"; \
	fi

.PHONY: lint-md-fix
lint-md-fix:
	@echo "Auto-fixing Markdown files..."
	@if command -v markdownlint-cli2 >/dev/null 2>&1; then \
		markdownlint-cli2 --fix "content/**/*.md"; \
	else \
		npx --yes markdownlint-cli2 --fix "content/**/*.md"; \
	fi

# --- Git Hooks ---

.PHONY: setup-hook
setup-hook:
	@echo "Setting up pre-commit hook..."
	@cp $(PRECOMMIT_SOURCE) $(PRECOMMIT_HOOK)
	@chmod +x $(PRECOMMIT_HOOK)
	@rm -f .git/hooks/post-commit
	@echo "pre-commit hook installed successfully."

.PHONY: remove-hook
remove-hook:
	@echo "Removing pre-commit hook..."
	@rm -f $(PRECOMMIT_HOOK)
	@echo "pre-commit hook removed."

# --- Misc ---

.PHONY: clean
clean:
	@echo "Cleaning generated Hugo files..."
	@rm -rf public resources/_gen
	@echo "Clean complete."

.PHONY: about
about:
	@echo "Author: Amine LOUHICHI"
	@echo "This project is maintained by Amine LOUHICHI. For any inquiries, please contact at aminelch@pm.me."
