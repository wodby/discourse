# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261129-0017-web-only := sha256:b7383182405bbf687ce3bbc017b0e9a233f4b0171b5f335c0ccac71737c45f43
BASE_IMAGE_DIGEST_2.0.20261129-0017-web-only-stable := sha256:7234793a109d55ebcf1b9333576cf3ba96e262f679bbf02b76d741453bbab3ed

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
