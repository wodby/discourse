# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261213-0020-web-only := sha256:30addfd49778aea01d4a1ce62d1ef24abd18078f80dcfe5f94ca4418bdf6440a
BASE_IMAGE_DIGEST_2.0.20261213-0020-web-only-stable := sha256:00e6a6955da5777b845b0e1fd4669538e7b4a41621d2550cb98719ec35a5c51e

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
