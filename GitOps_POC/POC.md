# Infrastructure GitOps | Terraform GitOps POC (SCRUM-610)

<p align="center">
  <img width="90" height="auto" alt="gitops-icon" src="https://img.icons8.com/color/96/git.png" />
</p>

---

# Author Table

| **Author**    | **Created On** | **Version** | **Last Updated By** | **Last Edited On** | **L0 Reviewer**      | **L1 Reviewer** | **L2 Reviewer**    |
| ------------- | -------------- | ----------- | ------------------- | ------------------ | -------------------- | --------------- | ------------------ |
| Anurag Maurya | 23-09-2026     | v1          | Anurag Maurya       | 23-09-2026         | Divya M/Vishal Tyagi | Aayush Verma    | Mahesh Kumar/Varun |

---

# Table of Contents

1. [Introduction](#1-introduction)
2. [What is Terraform GitOps](#2-what-is-terraform-gitops)
3. [Why Terraform GitOps Is Used](#3-why-terraform-gitops-is-used)
4. [POC Directory Structure](#4-poc-directory-structure)
5. [How the GitOps Workflow Works](#5-how-the-gitops-workflow-works)
   - [5.1 Workflow Diagram](#51-workflow-diagram)
6. [Verification on Jenkins and AWS](#6-verification-on-jenkins-and-aws)
7. [Advantages and Disadvantages](#7-advantages-and-disadvantages)
8. [Best Practices](#8-best-practices)
9. [Conclusion](#9-conclusion)
10. [Contact Information](#10-contact-information)
11. [References](#11-references)

---

# 1. Introduction

This document covers the Proof of Concept (POC) for implementing a **Terraform GitOps** workflow using **GitHub** and **Jenkins** (Ticket: `SCRUM-610`). It shows how infrastructure changes and drift reconciliation are driven automatically from Git without engineers running `terraform apply` manually from their laptops.

---

# 2. What is Terraform GitOps

**Terraform GitOps** is a workflow where a Git repository is the single source of truth for your cloud infrastructure. Every change goes through a Git commit and Pull Request, and an automated pipeline detects differences (drift or new changes) and applies them to AWS.

### In Simple Terms

Instead of someone running `terraform apply` on their local machine, you push a change to Git, and the pipeline automatically checks what changed, shows the plan, and updates AWS to match Git.

---

# 3. Why Terraform GitOps Is Used

Running Terraform manually from local laptops creates common team issues:

- **Unreviewed changes:** Someone can apply a change to AWS without anyone else reviewing it first.
- **Configuration drift:** Manual edits in the AWS Console leave Git out of sync with what is actually running.
- **Shared credential risk:** Every engineer needs local AWS admin keys instead of keeping credentials locked inside Jenkins.
- **No clear audit trail:** It becomes hard to track which commit caused which infrastructure change.

| **Problem with Manual Terraform** | **How GitOps Solves It** |
| --- | --- |
| Local `apply` from engineer laptops | All `plan` and `apply` steps run inside Jenkins |
| Drift from manual AWS Console edits | `terraform plan -detailed-exitcode` detects drift automatically |
| Local AWS access keys on laptops | Jenkins uses centralized `aws-terraform-kubeclan` credentials |
| Missing change history | Every AWS update maps directly to a Git commit and build log |

---

# 4. POC Directory Structure

```text
GitOps_POC/
├── Jenkinsfile         # GitOps pipeline (fmt, validate, drift check, apply/destroy, Slack/Email)
├── main.tf             # AWS provider + declarative SSM Parameter resource
├── variables.tf        # Typed input variable declarations
├── terraform.tfvars    # Declarative values managed in Git
├── backend.tf          # S3 remote state (otms-dev-tfstate)
├── outputs.tf          # Resource outputs (name, ARN, version)
├── versions.tf         # Terraform and AWS provider version constraints
└── POC.md              # This POC document
```

---

# 5. How the GitOps Workflow Works

1. An engineer updates `GitOps_POC/terraform.tfvars` (for example, changing `replicas` or tags) and pushes to GitHub (`SCRUM-610-ANURAAG`).
2. The Jenkins GitOps job (`Team-KubeClan/SCRUM-610-ANURAAG-GITOPS-POC`) checks out the repository and runs `terraform fmt -check`, `terraform init`, and `terraform validate`.
3. Jenkins runs `terraform plan -detailed-exitcode -var-file="terraform.tfvars" -out=tfplan`:
   - Exit code `0` means AWS matches Git (zero drift, apply stage is skipped).
   - Exit code `2` means new Git changes or AWS drift were detected.
4. When `GITOPS_ACTION` is `SYNC` and changes exist, Jenkins runs `terraform apply -auto-approve tfplan` to reconcile AWS with Git.
5. Finally, Jenkins sends a Slack message to `#p19-slack-notification` and an HTML summary email.

### 5.1 Workflow Diagram

```text
Developer pushes to GitHub (SCRUM-610-ANURAAG)
        |
        v
Jenkins GitOps Pipeline (SCRUM-610-ANURAAG-GITOPS-POC)
        |
        +--> 1. terraform fmt -check & init (S3 backend: otms-dev-tfstate)
        +--> 2. terraform validate
        +--> 3. terraform plan -detailed-exitcode
        |          |-- exit 0 -> No drift (skip apply)
        |          +-- exit 2 -> Changes/drift found -> terraform apply
        |
        v
AWS (ap-south-1): /otms/dev/gitops-poc/service-config reconciled
        |
        v
Notifications: Slack (#p19-slack-notification) + Email
```

---

# 6. Verification on Jenkins and AWS

### Pipeline Execution Summary

| **Build** | **Action** | **Result** | **Details** |
| --- | --- | --- | --- |
| **Build #3** | `SYNC` | Success | Provisioned `/otms/dev/gitops-poc/service-config` (`v1`) in `ap-south-1` and stored state in `otms-dev-tfstate`. |
| **Build #4** | `PLAN_ONLY` | Success | Confirmed exit code `0` (zero drift) when AWS matched Git state. |

### Verified AWS Resource

| **Resource** | **Details** |
| --- | --- |
| **SSM Parameter** | `/otms/dev/gitops-poc/service-config` (`ap-south-1`) |
| **S3 Remote State** | `s3://otms-dev-tfstate/gitops-poc/terraform.tfstate` |
| **Tags Applied** | `Application=gitops-poc`, `Owner=kubeclan`, `Environment=dev`, `CostCenter=otms-dev`, `ManagedBy=Terraform-GitOps` |

---

# 7. Advantages and Disadvantages

| **Advantages** | **Disadvantages** |
| --- | --- |
| Centralizes AWS credentials in Jenkins instead of developer laptops. | Requires discipline so team members stop making manual AWS Console edits. |
| Automatically detects drift using `-detailed-exitcode` before applying. | Needs remote state locking (`S3` / `DynamoDB`) to prevent concurrent runs. |
| Every infrastructure change has a Git commit and Jenkins build audit trail. | Initial pipeline and backend setup takes extra effort compared to local runs. |

---

# 8. Best Practices

| **Best Practice** | **Description** |
| --- | --- |
| **Always use remote state** | Store `.tfstate` in S3 (`otms-dev-tfstate`) so Jenkins and teammates share one state. |
| **Use `-detailed-exitcode` for drift** | Distinguish between "no changes" (`0`) and "drift/changes found" (`2`) cleanly. |
| **Protect `main` branch** | Require PR review and `PLAN_ONLY` pass before merging and running `SYNC`. |
| **Never hardcode AWS keys** | Bind credentials inside Jenkins (`aws-terraform-kubeclan`) at runtime. |

---

# 9. Conclusion

The Terraform GitOps POC (`SCRUM-610`) demonstrates a complete Git-driven infrastructure workflow using GitHub, Jenkins, and AWS S3 remote state. Changes and drift are detected automatically via `terraform plan -detailed-exitcode`, reconciled safely on `SYNC`, and reported to Slack and email.

---

# 10. Contact Information

| **Name** | **Email** |
| --- | --- |
| Anurag Maurya | <anurag.maurya.snaatak@mygurukulam.co> |

---

# 11. References

| **Reference** | **Description** |
| --- | --- |
| [Terraform CLI `plan` Documentation](https://developer.hashicorp.com/terraform/cli/commands/plan) | Reference for `-detailed-exitcode` and saved plan files. |
| [Terraform S3 Backend](https://developer.hashicorp.com/terraform/language/backend/s3) | Official guide for remote state storage in AWS S3. |
| [SCRUM-610 Branch on GitHub](https://github.com/SnaatakKubeClan/Terraform/tree/SCRUM-610-ANURAAG) | Source repository containing the GitOps POC code and Jenkinsfile. |
