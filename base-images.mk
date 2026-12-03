# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261203-0022-web-only := sha256:4a8b0e966061e9f3d23359e447f4294c0133de5c5de0adc01d53399dfc9255b7
BASE_IMAGE_DIGEST_2.0.20261203-0022-web-only-stable := sha256:bc95a517245857eae1ef25adf1fdb9a8b5e216e73ccccdeb5366862d5b388520

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
