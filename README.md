# devops-auto-deploy-pipeline
📄  README.md
# DevOps Auto-Deploy Pipeline

Production-grade CI/CD pipeline using GitLab CI/CD, Docker,
Kubernetes, Terraform, and AWS.

## Architecture
Code Push → GitLab CI/CD → Docker Build → K8s Deploy → AWS

## Tech Stack
- CI/CD: Jenkins declarative pipeline (5 stages)
- Containers: Docker, Kubernetes, Helm
- Infrastructure: Terraform, AWS EC2, S3
- Monitoring: Prometheus, Grafana
- Quality: SonarQube, Pytest

## Pipeline Stages
1. Test  — runs pytest unit tests
2. Build — builds and pushes Docker image
3. Dev   — auto deploys to dev environment
4. Test  — auto deploys to test environment
5. Prod  — manual approval then deploys to production

## Results
- Zero manual deployment steps
- Automated rollback on failure
- 3 isolated environments: dev, test, prod
