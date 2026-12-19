# kevnm67/kevnm67: GitHub profile README and its CI config (labelers,
# workflows). There is no code and no test suite: the gate is the set of
# pre-commit hooks in .pre-commit-config.yaml.
# Needs: pre-commit (https://pre-commit.com), git. The hooks fetch their own
# tools (Go for actionlint, Node for markdownlint-cli2) on first run.

.DEFAULT_GOAL := help
.PHONY: help setup lint ci gates

##@ Help

help: ## List targets
	@awk 'BEGIN {FS = ":.*##"; printf "Usage: make \033[36m<target>\033[0m\n"} \
	  /^[a-zA-Z_-]+:.*##/ {printf "  \033[36m%-8s\033[0m %s\n", $$1, $$2} \
	  /^##@/ {printf "\n\033[1m%s\033[0m\n", substr($$0, 5)}' $(MAKEFILE_LIST)

##@ Setup

setup: ## Install the git pre-commit hook
	pre-commit install

##@ Quality

lint: ## Run every hook on every file
	pre-commit run --all-files --show-diff-on-failure

ci: lint ## Same as lint (what CI runs)

gates: lint ## The push gate: fails on any finding
