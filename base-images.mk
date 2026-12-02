# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261202-0020-web-only := sha256:622b3c7f67dd34cac040fa4f6ae2f84d6c2c12260895aae8980d9deaa5f8f639
BASE_IMAGE_DIGEST_2.0.20261202-0020-web-only-stable := sha256:7fb03d36dadf9961e645438badfd2d8728668e94e7ef169d25f56c9ce388284e

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
