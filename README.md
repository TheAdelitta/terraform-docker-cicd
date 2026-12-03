# Terraform & Docker Infrastructure Validation

## Overview

**Option 4: Automated Infrastructure Validation**

This project uses Terraform to provision and manage a two-container Docker environment. An Alpine Linux test client verifies that an Nginx web server is accessible and serves the expected HTML content.

In industry, automated infrastructure validation can be integrated into CI/CD pipelines to detect deployment failures before applications are released.

## Infrastructure

- Nginx container (`web`)
- Alpine Linux container (`test-client`)
- Custom Docker network (`validation-network`)
- Read-only bind mount for `index.html`

Both containers communicate through the custom Docker network using container names instead of hardcoded IP addresses.

## Prerequisites

- Terraform
- Docker
- Bash
- Git

## Deployment

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

## Verification

Verify the running containers and network:

```bash
docker ps
docker network inspect validation-network
```

Test container communication and inspect the bind mount:

```bash
docker exec test-client wget -qO- http://web
docker inspect web --format '{{json .Mounts}}'
```

Run the automated validation script:

```bash
./test.sh
echo "Exit code: $?"
```

A successful test returns exit code 0.

To verify failure handling:

```bash
docker stop web
./test.sh
echo "Exit code: $?"
docker start web
./test.sh
echo "Exit code: $?"
```

The test returns exit code 1 when Nginx is unavailable and exit code 0 after the service is restored.

## Infrastructure Lifecycle

Verify that the deployed infrastructure matches the Terraform configuration:

```bash
terraform plan
```

The expected result is no changes.

Remove the deployed infrastructure:

```bash
terraform destroy
```
