# SCRUM-526 - Terraform Wrapper CI/CD POC

## 1. Objective
Validate Terraform wrapper code through an automated CI pipeline without making infrastructure changes.

## 2. Wrapper Purpose
The Terraform wrapper provides a consistent way to configure and deploy reusable Terraform modules across environments.

## 3. Environment Structure
Environment-specific configuration is maintained separately using variables and tfvars files.

Example:
- QA
- Development
- Production

## 4. CI Pipeline Stages
1. Checkout source code
2. Terraform format check
3. Terraform initialization
4. Terraform validation
5. TFLint static analysis
6. Terraform plan
7. Archive validation and plan reports

The CI pipeline must not execute terraform apply.

## 5. Variables and Secrets
- Non-sensitive configuration is maintained through Terraform variables.
- Sensitive values must be stored in Jenkins Credentials.
- Backend configuration must use an approved remote state bucket.
- Secrets must not be committed to Git.

## 6. State Management
The POC currently uses local state because backend initialization is disabled.
Remote S3 backend configuration will be enabled after confirming the approved state bucket and access permissions.

## 7. Workflow Diagram

```mermaid
flowchart TD
    A[Git Commit or Pull Request] --> B[Jenkins CI]
    B --> C[Terraform Format]
    C --> D[Terraform Init]
    D --> E[Terraform Validate]
    E --> F[TFLint]
    F --> G[Terraform Plan]
    G --> H[Archive Reports]
    H --> I[Pull Request Review]
    I --> J[Manual Approval]
    J --> K[Controlled CD POC]

``` 
