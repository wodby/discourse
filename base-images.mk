# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261208-0135-web-only := sha256:f2c9e328a50d73f5ccb38de2d4862aa8b5fc2250104ef583d4cfba3812539622
BASE_IMAGE_DIGEST_2.0.20261208-0135-web-only-stable := sha256:6b024d0d5925e091f929fd20a9bcacef884c86b08a04337853de238980522e05

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
