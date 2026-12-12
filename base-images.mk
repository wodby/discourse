# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261212-0018-web-only := sha256:e3708dd09ec0ebdde67bb53def413ad6f12e0b87629bdb3b7ff04a1c88414f82
BASE_IMAGE_DIGEST_2.0.20261212-0018-web-only-stable := sha256:f7213b4f56f6b759dc0a0356b30cd97239ee162e983c2694871b42a475c2dcc5

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
