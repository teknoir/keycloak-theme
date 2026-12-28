# Build the Teknoir custom Keycloak theme image.
# The theme files are copied into /opt/keycloak/themes/ so that Keycloak
# picks them up automatically on startup without any additional configuration.
# The base version is a literal so Dependabot (.github/dependabot.yml, docker) can bump it.
# Before landing ANY bump of it (patch releases migrate the database and change templates too):
#   1. Read the Keycloak upgrading guide for every release in between
#      (keycloak/keycloak docs/documentation/upgrading/topics/changes/), e.g. 26.8.2 made the Admin
#      API require the kc-admin-api scope.
#   2. Diff upstream themes/src/main/resources/theme/keycloak.v2/login/template.ftl between the two
#      tags and port it into themes/teknoir-theme/login/template.ftl, which overrides all of it.
#   3. Bump keycloak-config-cli to the build for the new minor (platform-applications-gitops
#      charts/auth/values.yaml, keycloakConfig.image.tag).
#   4. pg_dump the keycloak database on staging first: Keycloak cannot downgrade a migrated
#      database, so a revert alone is no rollback.
FROM quay.io/keycloak/keycloak:26.8.4-2

COPY themes/teknoir-theme /opt/keycloak/themes/teknoir-theme
