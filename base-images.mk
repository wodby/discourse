# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261207-0732-web-only := sha256:9051e4e05aa66d661ec9d48dccaa44997daf9e58903762a30fdbecc370e75b69
BASE_IMAGE_DIGEST_2.0.20261207-0732-web-only-stable := sha256:fa9d66f166291d66696fc8613450d7e06f8ffea2e0032e41aa1964b4f94c9ce8

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
