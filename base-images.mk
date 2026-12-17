# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261217-0013-web-only := sha256:5caf6db470308f5bb0aa61bbb64720a7feae8fefb8e8f0682f17678a053eb103
BASE_IMAGE_DIGEST_2.0.20261217-0013-web-only-stable := sha256:aa2c730bceada7c72fe5cbbd18402e5d24d2f9616c83bfa36b60bd47fff9ca76

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
