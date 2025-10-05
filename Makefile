SHELL := bash
.SHELLFLAGS := -eu -o pipefail -c
MAKEFLAGS += --warn-undefined-variables
MAKEFLAGS += --no-builtin-rules

WORKSPACE_DIR := $(dir $(realpath $(lastword $(MAKEFILE_LIST))))

.PHONY: all
all: update format

.PHONY: update
update:
	bazel mod deps
	bazel run @tweag-credential-helper//installer

.PHONY: format
format:
	bazel run //build/tools:buildifier.fix

.PHONY: remote
remote:
	bazel build //:all_platforms --config=rbe
