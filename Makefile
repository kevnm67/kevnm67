# Gate command: the gate fails on any finding or missing tool.
# Needs: actionlint, ruby, node (markdownlint-cli2 is fetched at the pin).
MDLINT := markdownlint-cli2@0.24.2

.DEFAULT_GOAL := help
.PHONY: help gates

help: ## List targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | sed 's/:.*## /\t/'

gates: ## actionlint, YAML load, markdownlint, git diff --check
	actionlint .github/workflows/*.yml
	git ls-files '*.yml' '*.yaml' | xargs ruby -ryaml -e \
	  'ARGV.each { |f| YAML.load_file(f, aliases: true) }'
	npx --yes $(MDLINT) --config .markdownlint.yaml README.md
	git diff --check
