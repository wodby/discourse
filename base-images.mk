# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261208-0015-web-only := sha256:cf74f85c32fc0036e51c93ed29fb8d03bce8f73995e83b60dd358b654eebca5d
BASE_IMAGE_DIGEST_2.0.20261208-0015-web-only-stable := sha256:8725aa98e5ebef44fdfeb502afdd91d78e5c0b7ae39b2807bd561e354547d486

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
