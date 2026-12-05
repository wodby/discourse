# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261205-0015-web-only := sha256:ea00f575492761efc25ebb89ee565ca1a7d7d429688c53c6863bf6d51c8f29fe
BASE_IMAGE_DIGEST_2.0.20261205-0015-web-only-stable := sha256:d0460df7125d4739e8329877528d54f4dfc5c916b8123e257b2144084fbff6f4

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
