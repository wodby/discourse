# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261204-0021-web-only := sha256:3f485943d60f4e8965e1f6fe61129184e5abba680618ed74fbd5a8f05c4d359d
BASE_IMAGE_DIGEST_2.0.20261204-0021-web-only-stable := sha256:e171f265e9f3cd9828c34e79e0d6cda5eacda68ddb4ca56c27e86fbaa3f87e24

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
