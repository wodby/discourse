# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261206-0017-web-only := sha256:29ce02caa8349b4d5acc37230e0e9aa6ab2eb96c72edc0bff1519964545ea8a2
BASE_IMAGE_DIGEST_2.0.20261206-0017-web-only-stable := sha256:339d1e3547bd1093fd7e4e88f3149afb096f6c5ddcfa20c8b05d5b02cb3e0d01

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
