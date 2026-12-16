# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261216-0017-web-only := sha256:e8c5048a681e59aee1daee0f3f5045969e9b943015ceddf771db8619f04248b2
BASE_IMAGE_DIGEST_2.0.20261216-0017-web-only-stable := sha256:08f96bda23e0567b94de6d5ae670e98b99e46815db97955c1e71ed6901175558

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
