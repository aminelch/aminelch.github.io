PRECOMMIT_HOOK := .git/hooks/post-commit
HOOK_SOURCE := ./scripts/post-commit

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
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "lint-md" "Lint markdown files in content/"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "lint-md-fix" "Auto-fix markdown files in content/"
	@printf "\n"
	@printf "  $(YELLOW)Git Hooks & Remotes:$(RESET)\n"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "setup-hook" "Copy the post-commit hook to .git/hooks and make it executable"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "remove-hook" "Remove the post-commit hook from .git/hooks"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "push-to-gitlab" "Push commits to GitLab remote"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "push-to-github" "Push commits to GitHub remote"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "push-to-all-remotes" "Push commits to both GitLab and GitHub remotes"
	@printf "\n"
	@printf "  $(YELLOW)Misc:$(RESET)\n"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "clean" "No operation (useful for cleanup or resetting)"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "about" "Display information about the author"
	@printf "    $(CYAN)%-22s$(RESET) %s\n" "help" "Display this help message"

# --- Development ---

.PHONY: serve
serve:
	@hugo serve --noHTTPCache --ignoreCache

# --- Linting ---

.PHONY: lint
lint: lint-md

.PHONY: lint-md
lint-md:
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

# --- Git Hooks & Remotes ---

.PHONY: setup-hook
setup-hook:
	@echo "Setting up post-commit hook..."
	@cp $(HOOK_SOURCE) $(PRECOMMIT_HOOK)
	@chmod +x $(PRECOMMIT_HOOK)
	@echo "post-commit hook installed successfully."

.PHONY: remove-hook
remove-hook:
	@echo "Removing post-commit hook..."
	@if [ -f $(PRECOMMIT_HOOK) ]; then rm $(PRECOMMIT_HOOK); echo "post-commit hook removed."; else echo "No post-commit hook to remove."; fi

.PHONY: push-to-all-remotes
push-to-all-remotes:
	@bash $(HOOK_SOURCE)

.PHONY: push-to-gitlab
push-to-gitlab:
	@echo "Pushing commits to gitlab"
	@bash $(HOOK_SOURCE) gitlab

.PHONY: push-to-github
push-to-github:
	@echo "Pushing commits to github"
	@bash $(HOOK_SOURCE) origin

# --- Misc ---

.PHONY: clean
clean:
	@echo "Nothing to clean."

.PHONY: about
about:
	@echo "Author: Amine LOUHICHI"
	@echo "This project is maintained by Amine LOUHICHI. For any inquiries, please contact at aminelch@pm.me."
