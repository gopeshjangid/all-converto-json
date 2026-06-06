SHELL := /bin/bash

ROOT_DIR := $(CURDIR)
VENV_DIR := $(ROOT_DIR)/.venv-local
UV_CACHE_DIR := $(ROOT_DIR)/.uv-cache
OUTPUT_DIR := $(ROOT_DIR)/.verification
PYTHON := $(VENV_DIR)/bin/python
CLI := $(VENV_DIR)/bin/all-converto-json
SAMPLE_PDF := packages/all-converto-json/tests/test_files/test.pdf
DOWNLOADS_DIR := $(HOME)/Downloads
FILE ?=
PDF ?= $(if $(FILE),$(DOWNLOADS_DIR)/$(FILE),$(SAMPLE_PDF))
OUT ?= $(OUTPUT_DIR)/output.md

.PHONY: help setup install pdf-md clean-local

help:
	@echo "Available commands:"
	@echo "  make setup   - Create isolated repo-local env if needed"
	@echo "  make install - Install or refresh PDF dependencies in the local env"
	@echo "  make pdf-md  - Setup env and convert sample PDF to Markdown"
	@echo "  make pdf-md FILE='exam.pdf' - Convert ~/Downloads/exam.pdf to Markdown"
	@echo "  make pdf-md PDF='/full/path/file.pdf' OUT='.verification/file.md' - Convert any PDF path"
	@echo "  make clean-local - Remove local env, uv cache, and verification outputs"

setup:
	@mkdir -p "$(UV_CACHE_DIR)" "$(OUTPUT_DIR)"
	@if [ ! -x "$(PYTHON)" ]; then UV_CACHE_DIR="$(UV_CACHE_DIR)" uv venv --python=3.11 "$(VENV_DIR)"; fi

install: setup
	@UV_CACHE_DIR="$(UV_CACHE_DIR)" uv pip install --python "$(PYTHON)" -e '.[pdf]'

pdf-md: setup
	@test -x "$(CLI)" || (echo "Missing $(CLI). Run: make install" && exit 1)
	@test -f "$(PDF)" || (echo "PDF not found: $(PDF)" && exit 1)
	@"$(CLI)" "$(PDF)" -o "$(OUT)"
	@echo "PDF input: $(PDF)"
	@echo "Markdown output: $(OUT)"
	@sed -n '1,24p' "$(OUT)"

clean-local:
	@rm -rf "$(VENV_DIR)" "$(UV_CACHE_DIR)" "$(OUTPUT_DIR)"
