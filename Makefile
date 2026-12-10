.PHONY: validate build stats

validate:
	./scripts/validate-db.sh
	./scripts/check-puml.sh

build:
	./scripts/build-report.sh

stats:
	./scripts/repo-stats.sh
