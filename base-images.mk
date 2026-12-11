# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261211-0018-web-only := sha256:f055ea98bf1369154f0dce86f749695372f9932844865dd9309c37cdb0bfeae2
BASE_IMAGE_DIGEST_2.0.20261211-0018-web-only-stable := sha256:8851280f25f0013990475aabaebd0e2a58f111d4f37fc113af05eb409376d4cf

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
