# Golden Owl DevOps Internship Challenge — Submission

## Submission Links & Summary

| Item | Details |
|---|---|
| **Public GitHub Repository** | https://github.com/ThanhDuy8386/goldenowl-devops-internship-challenge |
| **Live Deployment URL** | https://hello.ieltsonline.site |
| **Final Docker Image Size** | **111 MB** |

Verify live endpoint:

```bash
curl -I http://hello.ieltsonline.site
curl https://hello.ieltsonline.site
# {"message":"Welcome warriors to Golden Owl!"}
```

---

## Visual Flow Diagram

![Architecture and CI/CD Flow Diagram](./docs/image.png)

---

## Architecture & Implementation Overview

### 1. Docker Image Optimization (`src/Dockerfile`, `src/.dockerignore`)
- Multi-stage build (`node:22-alpine` → `alpine:3.21` with `nodejs`).
- Production-only install (`npm ci --omit=dev`) and pruning of misplaced dev packages (`eslint-plugin-jest`, `nodemon`) in the build stage without modifying `src/package.json`.
- Non-root runtime user (`USER node`) with `NODE_ENV=production`.
- `.dockerignore` excludes tests, lint/format configs, and build metadata.
- Final image size: **111 MB** uncompressed (**29.6 MB** compressed).

### 2. CI/CD Pipeline (`.github/workflows/ci-cd.yml`)

**Feature branch push / Pull Request to `master` (CI):**

```text
Push / PR ──▶ ESLint & Jest Tests ──▶ Docker Build ──▶ Trivy Vulnerability Scan
```

**Push / Merge to `master` (CI + CD):**

```text
Merge to master ──▶ ESLint & Jest Tests ──▶ Docker Build ──▶ Trivy Scan
    ──▶ GitHub OIDC Auth ──▶ Push Image to Amazon ECR (:commit-sha)
    ──▶ Update ECS Task Definition ──▶ Rolling Deploy to ECS Fargate (Auto-Rollback)
    ──▶ HTTPS Smoke Test (curl https://hello.ieltsonline.site)
```

*Workflow skips runs when changes only touch `README.md`, `docs/**`, or `terraform/**`.*

### 3. AWS Infrastructure via Terraform (`terraform/`)

| File | AWS Services | Role |
|---|---|---|
| `network.tf` | VPC (`10.0.0.0/16`), IGW, 2 Public Subnets (`10.0.1.0/24` in `us-east-1a`, `10.0.2.0/24` in `us-east-1b`), Route Table, Security Groups | Network setup across 2 AZs; `alb-sg` exposes ports `80`/`443` publicly while `ecs-tasks-sg` restricts port `3000` strictly to `alb-sg`. |
| `ecr.tf` | Amazon ECR + Lifecycle Policy | Stores immutable Docker images (`scan_on_push = true`) and automatically expires old images. |
| `iam.tf` | IAM Roles + GitHub OIDC Provider | Keyless least-privilege deploy role for GitHub Actions (`master` only) and task execution role for ECS to pull images from ECR. |
| `acm.tf` | AWS Certificate Manager (ACM) | Issues and validates the TLS certificate for `hello.ieltsonline.site` (DNS hosted on GoDaddy). |
| `alb.tf` | Application Load Balancer, Target Group, HTTP/HTTPS Listeners | Redirects HTTP `80` → HTTPS `443` (`301`), terminates TLS, health-checks `GET /`, and routes traffic to ECS tasks on port `3000`. |
| `ecs.tf` | ECS Cluster, Task Definition, ECS Fargate Service | Runs serverless Node.js containers (`0.25 vCPU`, `512 MiB`) with zero-downtime rolling deployments and Circuit Breaker automatic rollback. |
| `autoscaling.tf` | Application Auto Scaling (Target Tracking) | Scales ECS tasks between `1` and `2` based on `50%` average CPU utilization. |

---

## Repository Structure

```text
.
├── .github/workflows/ci-cd.yml   # GitHub Actions CI/CD pipeline
├── docs/                         # Architecture & CI/CD diagram
├── src/                          # Node.js application, Dockerfile, .dockerignore
├── terraform/                    # Modular Terraform IaC for AWS
└── README.md                     # Submission documentation
```

---

## Running Locally

```bash
cd src
npm ci
npm test
npm start
```

### Provisioning Infrastructure with Terraform

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```
