# CI/CD Pipeline Integration

## Project Overview

This project demonstrates the integration of Git, GitHub,
GitHub Actions, Terraform, and Docker to automate the
building, deployment, and validation of a containerized
web application.

The application consists of a custom Nginx web server
and an Alpine Linux testing container connected through
a dedicated Docker network. GitHub Actions automates
the complete infrastructure deployment, testing, and
cleanup process.

## Technologies Used

- Git and GitHub - Version control and collaboration
- GitHub Actions - CI/CD automation
- Terraform - Infrastructure as Code
- Docker - Containerization
- Nginx - Web server
- Alpine Linux - Infrastructure testing
- Bash - Automated validation

## Architecture

```mermaid
flowchart TD
    A[GitHub Repository] --> B[GitHub Actions]
    B --> C[Build Custom Docker Image]
    C --> D[Terraform Initialization and Validation]
    D --> E[Terraform Plan and Apply]
    E --> F[Docker Network]
    F --> G[Nginx Web Container]
    F --> H[Alpine Test Container]
    H -->|HTTP Request| G
    H --> I[Automated Validation]
    I --> J[Infrastructure Consistency Check]
    J --> K[Terraform Destroy]
```

## Repository Structure

```text
terraform-docker-cicd/
├── .github/
│   └── workflows/
│       └── ci-cd.yml
├── .dockerignore
├── .gitignore
├── .terraform.lock.hcl
├── Dockerfile
├── README.md
├── index.html
├── main.tf
└── test.sh
```

## Deployment Environment

The project uses Docker as its deployment platform.
Local development and validation were performed using
WSL, Docker, and Terraform.

The automated CI/CD pipeline runs on a GitHub-hosted
Ubuntu runner using ubuntu-latest. Docker and Terraform
execute within the runner environment without requiring
a persistent cloud server or a self-hosted runner.

Each workflow execution builds, deploys, tests, and
removes the temporary infrastructure.

## Prerequisites

For local deployment:

- Git
- Docker with a running Docker daemon
- Terraform
- Bash

Access to the private GitHub repository is required
to clone the project.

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

Verify that the deployed infrastructure matches the
Terraform configuration:

```bash
terraform plan
```

Expected result:

```text
No changes. Your infrastructure matches the configuration.
```

## GitHub Actions Integration

The CI/CD workflow is defined in
`.github/workflows/ci-cd.yml`.

### Workflow Triggers

The workflow executes automatically when changes are
pushed to either of the following branches:

- main
- feature/cicd-pipeline

Manual execution is also supported through
workflow_dispatch.

### Workflow Execution

The pipeline automates the following operations:

1. Repository checkout
2. Terraform installation
3. Docker and Terraform version verification
4. Custom Docker image building
5. Terraform initialization
6. Terraform formatting and configuration validation
7. Infrastructure planning
8. Infrastructure deployment
9. Container and network verification
10. Application functionality verification
11. Automated infrastructure testing
12. Infrastructure consistency verification
13. Infrastructure cleanup

The workflow uses actions/checkout@v6 and
hashicorp/setup-terraform@v4.0.1.

Application verification includes retry attempts to
allow the Nginx server to finish initializing.

The infrastructure consistency check uses
terraform plan -detailed-exitcode to detect unexpected
configuration changes.

### Viewing Workflow Results

Navigate to the Actions tab in the GitHub repository
and select the Docker Terraform CI/CD workflow.

Select a workflow execution and open the
Build, Deploy, and Test job to inspect individual
build, deployment, and testing logs.

## Verified Results

The integrated CI/CD pipeline was successfully
executed on the main branch following the merge
of pull request #3.

The workflow demonstrated:

- Successful automatic execution on push
- Successful custom Docker image creation
- Successful provisioning of four Terraform resources
- Successful container startup and communication
- Successful retrieval of the custom HTML application
- Passing automated infrastructure tests
- No unexpected infrastructure changes
- Successful destruction of all four managed resources

Successful workflow execution:

[Docker Terraform CI/CD - Run #4](https://github.com/TheAdelitta/terraform-docker-cicd/actions/runs/47272482262)

## Infrastructure Cleanup

For local deployments, remove the Terraform-managed
infrastructure using:

```bash
terraform destroy -auto-approve
```

Verify the cleanup:

```bash
docker ps
terraform state list
```

The GitHub Actions workflow also includes an automated
cleanup step that attempts to destroy the provisioned
infrastructure even if an earlier workflow step fails,
provided Terraform has been initialized and a state
file exists.

The application image is built outside Terraform.
Locally retained Docker images are not necessarily
removed by Terraform destroy.

## Team Contributions

The project was divided into two primary responsibilities:

- Docker image development, Terraform configuration,
  local infrastructure validation, and documentation.
- GitHub Actions workflow development and CI/CD automation.

Both team members participated in collaborative code
reviews and integration verification.

Development was completed using separate feature
branches and reviewed pull requests before merging
changes into the main branch.

## Project Status

- [x] GitHub repository setup
- [x] Custom Docker image implementation
- [x] Terraform infrastructure implementation
- [x] Local deployment and validation
- [x] Collaborative code reviews
- [x] GitHub Actions integration
- [x] Automatic CI/CD triggers
- [x] End-to-end CI/CD verification
- [x] Automated infrastructure cleanup
