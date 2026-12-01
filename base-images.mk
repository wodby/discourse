# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261201-0023-web-only := sha256:66278bbc4cd9f44be2fbc290c601fe4192afecb42b611c4ffc228b8c7c8e2317
BASE_IMAGE_DIGEST_2.0.20261201-0023-web-only-stable := sha256:ddfce9cfd23582600b17969b115d96b889c966e67bdb3dee577d5f48916847f5

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
