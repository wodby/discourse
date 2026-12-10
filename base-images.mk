# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261210-0018-web-only := sha256:ff52c1c6b0d8cedba14f74bf4f460a7d6210eb6f252c80d943281c9b08c2f7de
BASE_IMAGE_DIGEST_2.0.20261210-0018-web-only-stable := sha256:1400db4926948b6100acc935473e7d58ce8cd972661d6cf7cdbb7b9a08f6893d

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
