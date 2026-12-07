AWS_S3_BUCKET ?= charts.getup.io

.ONESHELL:
.EXPORT_ALL_VARIABLES:

all:
	@echo -e 'Targets:\n'
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-16s %s\n", $$1, $$2}'

clean: ## Remove ./repo
	rm -rf ./repo

# NOTE: build-mirror must run before build-local
release: check-git download-repo build-mirror build-local checksum upload-repo ## Full build and release

checksum: ## Build sha512sum in repo/CHECKSUM.txt
	@echo Checksuming...
	find repo/ -type f | grep -v ^repo/CHECKSUM.txt | xargs -l sha512sum > repo/CHECKSUM.txt

check-git: ## Check if git has stale files
	./check.sh

download-repo: ## Download chart repo from $AWS_S3_BUCKET
	./download.sh

upload-repo: ## Upload chart repo to $AWS_S3_BUCKET
	./upload.sh

build-local: ## Build all local charts (developed by us) into local ./repo dir
	./build.sh

build-mirror: ## Build mirror in ./repo dir from external 3rd-party charts
	./mirror.sh

test: ## Test local charts
	./test-charts
