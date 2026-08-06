.PHONY: install lint test verify

install:
	@test -f README.md
	@echo "super.client: no package dependencies yet"

lint:
	@test -f README.md
	@echo "super.client: no linter configured yet"

test: verify

verify:
	@test -f README.md
	@test -d .git
	@echo "super.client environment ready"
