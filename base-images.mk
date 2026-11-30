# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261130-0018-web-only := sha256:dade3695f5987caa06d68d9391a9bb9dc7a49ead2bda8c416f2ce17bce59196f
BASE_IMAGE_DIGEST_2.0.20261130-0018-web-only-stable := sha256:fcd64086213dfc97b25e5ed5a89a8588663f1218caa850c9f74a2493e6227243

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
