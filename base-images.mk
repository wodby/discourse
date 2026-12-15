# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261215-0019-web-only := sha256:32175fc3d7ba7f5f430705b105c7ff8c380d16786f5cc5d93e71a5f58a9838e2
BASE_IMAGE_DIGEST_2.0.20261215-0019-web-only-stable := sha256:d335edaee9428581b871b6faa3e05e30bb6b67baff176690ddb5ef98447169e5

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
