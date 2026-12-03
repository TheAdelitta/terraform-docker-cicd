# CI/CD Pipeline Integration

## Project Overview

This project demonstrates the integration of Git, GitHub,
GitHub Actions, Terraform, and Docker to automate the
building, deployment, and validation of a containerized
web application.

The application consists of a custom Nginx web server
and an Alpine Linux testing container connected through
a dedicated Docker network.

## Technologies Used

- Git and GitHub - Version control and collaboration
- GitHub Actions - CI/CD automation
- Terraform - Infrastructure as Code
- Docker - Containerization
- Nginx - Web server
- Alpine Linux - Infrastructure testing
- Bash - Automated validation

## Architecture

The intended CI/CD pipeline is illustrated below.

```mermaid
flowchart TD
    A[GitHub Repository] --> B[GitHub Actions]
    B --> C[Build Custom Docker Image]
    C --> D[Terraform Apply]
    D --> E[Docker Network]
    E --> F[Nginx Web Container]
    E --> G[Alpine Test Container]
    G -->|HTTP Request| F
    G --> H[Automated Validation]
```

## Repository Structure

```text
terraform-docker-cicd/
├── .dockerignore
├── .gitignore
├── .terraform.lock.hcl
├── Dockerfile
├── README.md
├── index.html
├── main.tf
└── test.sh
```

The GitHub Actions workflow will be added under
`.github/workflows/` during CI/CD integration.

## Prerequisites

For local deployment:

- Git
- Docker with a running Docker daemon
- Terraform
- Bash

## Local Deployment

Clone the repository:

```bash
git clone https://github.com/TheAdelitta/terraform-docker-cicd.git
cd terraform-docker-cicd
```

Build the custom application image:

```bash
docker build -t validation-web:local .
```

Initialize and validate Terraform:

```bash
terraform init
terraform fmt -check
terraform validate
```

Preview the infrastructure changes:

```bash
terraform plan
```

Deploy the infrastructure:

```bash
terraform apply -auto-approve
```

Terraform provisions four managed resources:

- A custom Docker network named validation-network
- An Alpine Docker image
- An Nginx container named web
- An Alpine container named test-client

The custom Nginx application image is built separately
and referenced by Terraform.

## Automated Infrastructure Validation

Verify that both containers are running:

```bash
docker ps
```

Retrieve the application from the testing container:

```bash
docker exec test-client wget -qO- http://web
```

Execute the automated validation script:

```bash
./test.sh
```

Expected output:

```text
Starting infrastructure validation...
PASS: HTTP request to web succeeded.
PASS: Expected HTML content was found.
All infrastructure tests passed.
```

The script returns exit code 0 when validation succeeds
and a nonzero exit code when validation fails.

## Infrastructure Consistency

Run Terraform again to verify that the deployed
infrastructure matches the configuration:

```bash
terraform plan
```

Expected result:

```text
No changes. Your infrastructure matches the configuration.
```

## GitHub Actions Integration

The planned GitHub Actions workflow will automate:

1. Repository checkout
2. Docker image building
3. Terraform initialization and validation
4. Infrastructure planning and deployment
5. Runtime verification
6. Automated application testing

The workflow configuration and execution details will
be finalized following CI/CD integration.

## Infrastructure Cleanup

Remove the Terraform-managed infrastructure:

```bash
terraform destroy -auto-approve
```

Verify the cleanup:

```bash
docker ps
terraform state list
```

## Team Contributions

The project is divided into two primary responsibilities:

- Docker image development, Terraform configuration,
  and local infrastructure validation.
- GitHub Actions workflow development and CI/CD automation.

Both team members participate in code reviews,
integration testing, and project documentation.

## Project Status

- [x] GitHub repository setup
- [x] Custom Docker image implementation
- [x] Terraform infrastructure implementation
- [x] Local deployment and validation
- [x] Collaborative infrastructure code review
- [ ] GitHub Actions integration
- [ ] End-to-end CI/CD verification
