# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261209-0015-web-only := sha256:f573ba06f8f88d473a2a1f13f0dce0fcef3fb7d0720b3d76399ea2d59f70d837
BASE_IMAGE_DIGEST_2.0.20261209-0015-web-only-stable := sha256:3d07c562abe6a140c301ad581b43ef7ef1fe41743aced5fcf61078cc0a73ddfc

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
