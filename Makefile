NINJA := ninja

PACKAGES_DIR := $(PWD)/packages
IMAGES_DIR := $(PWD)/images
PACKAGES_OUTDIR := $(PWD)/.cache/packages
IMAGES_OUTDIR := $(PWD)/.cache/images

MELANGE_FLAGS := --apk-cache-dir '$(PWD)/.cache/apk' --cache-dir '$(PWD)/.cache/melange'
APKO_FLAGS := --cache-dir '$(PWD)/.cache/apk'

REGISTRY_PREFIX := apko.local

ARCH := $(shell uname -m)

-include .env

build.ninja:
	@$(PWD)/cmd/pipeline ninja \
		--packages-dir $(PACKAGES_DIR) \
		--packages-outdir $(PACKAGES_OUTDIR) \
		--images-dir $(IMAGES_DIR) \
		--images-outdir "$(IMAGES_OUTDIR)" \
		--melange-flags "$(MELANGE_FLAGS)" \
		--apko-flags "$(APKO_FLAGS)" \
		--registry-prefix "$(REGISTRY_PREFIX)" \
		--arch $(ARCH)

ninja: build.ninja

pkg-%: ninja
	@$(NINJA) "$@"

lock-%: ninja
	@$(NINJA) "$@"

img-%: ninja
	@$(NINJA) "$@"

publish-%: ninja
	@$(NINJA) "$@"

matrix:
	@$(PWD)/cmd/pipeline matrix  --arch $(ARCH) -- $(TARGETS)

clean:
	rm -rf build.ninja .ninja_deps .ninja_log

.PHONY: ninja matrix clean
