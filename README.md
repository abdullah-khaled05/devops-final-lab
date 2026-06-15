# DevOps Final Lab

Simple containerized web application covering Docker, CI/CD, Terraform (AWS), and ECR deployment.

## Project Structure

```
devops-final-lab/
├── index.html              # Web application
├── Dockerfile              # Container definition
├── .github/workflows/      # GitHub Actions CI/CD
├── azure-pipelines.yml     # Azure DevOps CI/CD (optional)
├── terraform/              # AWS infrastructure (main.tf)
└── scripts/                # ECR deployment scripts
```

---

## Q1: Docker Web Application

### Build image

```powershell
docker build -t devops-lab-image .
```

### Run on port 8080

```powershell
docker run -d --name devops-lab-app -p 8080:80 devops-lab-image
```

### Verify

Open: http://localhost:8080

### Show containers and images

```powershell
docker ps
docker images
```

---

## Q2: CI/CD Pipeline

### GitHub Actions

1. Create a GitHub repository and push this project.
2. Pipeline file: `.github/workflows/ci-cd.yml`
3. Triggers on every push to `main` or `master`.
4. Steps: checkout → Docker build → success message.

### Azure DevOps (alternative)

Use `azure-pipelines.yml` when creating a YAML pipeline in Azure DevOps.

---

## Q3: Terraform Infrastructure (AWS)

AWS equivalents:

| Lab requirement   | AWS resource              |
|-------------------|---------------------------|
| Resource Group    | `aws_resourcegroups_group` |
| Virtual Network   | `aws_vpc`                 |
| Storage Account   | `aws_s3_bucket`           |

### Commands

```powershell
cd terraform
terraform init
terraform plan
terraform apply
```

### Verify in AWS

```powershell
aws resource-groups list-groups --region us-east-1
aws ec2 describe-vpcs --filters "Name=tag:Project,Values=devops-final-lab"
aws s3 ls | findstr devops-final-lab
```

---

## Q4: Deploy to AWS ECR

Prerequisites: AWS CLI configured (`aws configure`), Docker running.

```powershell
cd scripts
.\deploy-ecr.ps1 -AwsRegion us-east-1 -AwsAccountId YOUR_ACCOUNT_ID
```

Manual steps for instructor demo:

1. **Create ECR repo** – `aws ecr create-repository --repository-name devops-lab-image`
2. **Login to ECR** – `aws ecr get-login-password | docker login ...`
3. **Tag and push** – build locally, tag with ECR URI, `docker push`
4. **Pull on another system** – `docker pull <ecr-uri>`
5. **Run container** – `docker run -d -p 8080:80 <ecr-uri>`
6. **Verify** – http://localhost:8080

---

## Cleanup

```powershell
docker stop devops-lab-app devops-lab-ecr
docker rm devops-lab-app devops-lab-ecr
cd terraform
terraform destroy
```
