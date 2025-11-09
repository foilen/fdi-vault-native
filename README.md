# Description

A lightweight image that will download and run any Linux native application from Simple File Vault (https://github.com/foilen/simple_file_vault).

You can point to a specific version or a tag. If it is a tag and the previous files of the same version are already downloaded (if you keep the same volume between runs), it will not download them again.

The downloaded binary will be made executable and run directly.

# Build and test

```
./create-local-release.sh && \
docker run -ti --rm \
    -p 8080:8080 \
    -v /tmp/fdi-vault-native-test/:/app \
    -e VAULT_HOSTNAME=deploy.foilen.com \
    -e VAULT_NAMESPACE=test-vault-native \
    -e VAULT_VERSION=latest \
    -e VAULT_FILE=test-vault-native \
    --name fdi-vault-native-test \
    fdi-vault-native:main-SNAPSHOT
```

# Available environment config and their defaults

- VAULT_HOSTNAME: The hostname where the vault is running
- VAULT_USER: The user to use to download from the vault (default: none for public vault)
- VAULT_PASSWORD: The password to use to download from the vault (default: none for public vault)
- VAULT_NAMESPACE: The namespace to use to download from the vault
- VAULT_VERSION: The version or tag to use
- VAULT_FILE: The binary file to download and execute

# Usage

```
./create-local-release.sh

docker run -ti --rm \
    -v /tmp/fdi-vault-native-test/:/app \
    -p 8080:80 \
    -e VAULT_HOSTNAME=$VAULT_HOSTNAME \
    -e VAULT_USER=$VAULT_USER \
    -e VAULT_PASSWORD=$VAULT_PASSWORD \
    -e VAULT_NAMESPACE=xxxxxxxxx \
    -e VAULT_VERSION=xxxxxxxxx \
    -e VAULT_FILE=xxxxxxxxx \
    --name fdi-vault-native-test \
    foilen/fdi-vault-native:latest
```
