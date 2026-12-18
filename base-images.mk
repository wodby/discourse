# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := discourse/base
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_2.0.20261218-0014-web-only := sha256:8bbbf0236dc5326e41e2898ee97342d9f76281eefacf7558bb121046e47a1102
BASE_IMAGE_DIGEST_2.0.20261218-0014-web-only-stable := sha256:17abc3709660ad14d9e947910520eed979ea713a5b520680c35948b1142c13bd

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
