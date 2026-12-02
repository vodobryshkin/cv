SHELL := /bin/sh

TYPST_VERSION := 0.15.1

SRS_SOURCE := ./main.typ
SRS_OUTPUT := dist/cv.pdf
PRINT_OUTPUT := dist/cv-print.pdf

TOOLS_DIR := .tools
TYPST_DIR := $(TOOLS_DIR)/typst/$(TYPST_VERSION)
TYPST_BIN := $(TYPST_DIR)/typst
FONTS_DIR := $(TOOLS_DIR)/fonts

ROBOTO_REGULAR := $(FONTS_DIR)/Roboto.ttf
ROBOTO_ITALIC := $(FONTS_DIR)/Roboto-Italic.ttf
MONTSERRAT_REGULAR := $(FONTS_DIR)/Montserrat.ttf
MONTSERRAT_ITALIC := $(FONTS_DIR)/Montserrat-Italic.ttf
LIBRE_BASKERVILLE_REGULAR := $(FONTS_DIR)/LibreBaskerville.ttf
LIBRE_BASKERVILLE_ITALIC := $(FONTS_DIR)/LibreBaskerville-Italic.ttf

FONT_FILES := \
    $(ROBOTO_REGULAR) \
    $(ROBOTO_ITALIC) \
    $(MONTSERRAT_REGULAR) \
    $(MONTSERRAT_ITALIC) \
    $(LIBRE_BASKERVILLE_REGULAR) \
    $(LIBRE_BASKERVILLE_ITALIC)

GOOGLE_FONTS_BASE := https://raw.githubusercontent.com/google/fonts/main/ofl

ROBOTO_REGULAR_URL := $(GOOGLE_FONTS_BASE)/roboto/Roboto%5Bwdth%2Cwght%5D.ttf
ROBOTO_ITALIC_URL := $(GOOGLE_FONTS_BASE)/roboto/Roboto-Italic%5Bwdth%2Cwght%5D.ttf
MONTSERRAT_REGULAR_URL := $(GOOGLE_FONTS_BASE)/montserrat/Montserrat%5Bwght%5D.ttf
MONTSERRAT_ITALIC_URL := $(GOOGLE_FONTS_BASE)/montserrat/Montserrat-Italic%5Bwght%5D.ttf
LIBRE_BASKERVILLE_REGULAR_URL := $(GOOGLE_FONTS_BASE)/librebaskerville/LibreBaskerville%5Bwght%5D.ttf
LIBRE_BASKERVILLE_ITALIC_URL := $(GOOGLE_FONTS_BASE)/librebaskerville/LibreBaskerville-Italic%5Bwght%5D.ttf

UNAME_S := $(shell uname -s)
UNAME_M := $(shell uname -m)

ifeq ($(UNAME_S),Linux)
ifeq ($(UNAME_M),x86_64)
TYPST_TARGET := x86_64-unknown-linux-musl
else ifneq ($(filter aarch64 arm64,$(UNAME_M)),)
TYPST_TARGET := aarch64-unknown-linux-musl
else
$(error Unsupported Linux architecture: $(UNAME_M))
endif
else ifeq ($(UNAME_S),Darwin)
ifeq ($(UNAME_M),x86_64)
TYPST_TARGET := x86_64-apple-darwin
else ifeq ($(UNAME_M),arm64)
TYPST_TARGET := aarch64-apple-darwin
else
$(error Unsupported macOS architecture: $(UNAME_M))
endif
else
$(error Unsupported OS: $(UNAME_S). Use Linux, macOS or WSL)
endif

TYPST_ARCHIVE := typst-$(TYPST_TARGET).tar.xz
TYPST_URL := https://github.com/typst/typst/releases/download/v$(TYPST_VERSION)/$(TYPST_ARCHIVE)

.PHONY: all build build-cv build-digit build-print bootstrap bootstrap-fonts check-fonts clean clean-all

all: build

build: build-digit

build-cv: build-digit

bootstrap: $(TYPST_BIN) bootstrap-fonts

$(TYPST_BIN):
	@set -eu; \
	command -v curl >/dev/null 2>&1 || { echo "Error: curl is required"; exit 1; }; \
	command -v tar >/dev/null 2>&1 || { echo "Error: tar is required"; exit 1; }; \
	echo "Downloading Typst $(TYPST_VERSION)..."; \
	tmp_dir="$$(mktemp -d)"; \
	trap 'rm -rf "$$tmp_dir"' EXIT INT TERM; \
	curl --fail --silent --show-error --location --retry 3 \
	    "$(TYPST_URL)" -o "$$tmp_dir/$(TYPST_ARCHIVE)"; \
	tar -xJf "$$tmp_dir/$(TYPST_ARCHIVE)" -C "$$tmp_dir"; \
	binary="$$(find "$$tmp_dir" -type f -name typst | head -n 1)"; \
	[ -n "$$binary" ] || { echo "Error: Typst binary not found in archive"; exit 1; }; \
	mkdir -p "$(TYPST_DIR)"; \
	cp "$$binary" "$(TYPST_BIN)"; \
	chmod +x "$(TYPST_BIN)"; \
	"$(TYPST_BIN)" --version

bootstrap-fonts: $(FONT_FILES)

$(FONTS_DIR):
	@mkdir -p "$@"

$(ROBOTO_REGULAR): FONT_URL := $(ROBOTO_REGULAR_URL)
$(ROBOTO_ITALIC): FONT_URL := $(ROBOTO_ITALIC_URL)
$(MONTSERRAT_REGULAR): FONT_URL := $(MONTSERRAT_REGULAR_URL)
$(MONTSERRAT_ITALIC): FONT_URL := $(MONTSERRAT_ITALIC_URL)
$(LIBRE_BASKERVILLE_REGULAR): FONT_URL := $(LIBRE_BASKERVILLE_REGULAR_URL)
$(LIBRE_BASKERVILLE_ITALIC): FONT_URL := $(LIBRE_BASKERVILLE_ITALIC_URL)

$(FONT_FILES): | $(FONTS_DIR)
	@echo "Downloading $(@F)..."
	@curl --fail --silent --show-error --location --retry 3 "$(FONT_URL)" -o "$@.tmp"
	@mv "$@.tmp" "$@"

check-fonts: $(TYPST_BIN) bootstrap-fonts
	@set -eu; \
	fonts="$$( "$(TYPST_BIN)" fonts --font-path "$(FONTS_DIR)" )"; \
	for font in "Roboto" "Montserrat" "Libre Baskerville"; do \
	    if ! printf '%s\n' "$$fonts" | grep -Fqx "$$font"; then \
	        echo "Error: Typst cannot find font family: $$font"; \
	        exit 1; \
	    fi; \
	done; \
	echo "Fonts OK: Roboto, Montserrat, Libre Baskerville"

build-digit: CV_MODE := digit
build-digit: CV_OUTPUT := $(SRS_OUTPUT)

build-print: CV_MODE := print
build-print: CV_OUTPUT := $(PRINT_OUTPUT)

build-digit build-print: check-fonts
	@set -eu; \
	[ -f "$(SRS_SOURCE)" ] || { echo "Error: $(SRS_SOURCE) not found"; exit 1; }; \
	mkdir -p "$$(dirname "$(CV_OUTPUT)")"; \
	"$(TYPST_BIN)" compile \
	    --root . \
	    --font-path "$(FONTS_DIR)" \
	    --input "cv-mode=$(CV_MODE)" \
	    "$(SRS_SOURCE)" \
	    "$(CV_OUTPUT)"; \
	echo "Built $(CV_OUTPUT)"

clean:
	rm -rf dist

clean-all: clean
	rm -rf "$(TOOLS_DIR)"