# Build the Teknoir custom Keycloak theme image.
# The theme files are copied into /opt/keycloak/themes/ so that Keycloak
# picks them up automatically on startup without any additional configuration.
# The base version is a literal so Dependabot (.github/dependabot.yml, docker) can bump it.
FROM quay.io/keycloak/keycloak:26.8.3

COPY themes/teknoir-theme /opt/keycloak/themes/teknoir-theme
