# DevOps Final Lab — Project Flowchart

End-to-end flow from source code to cloud deployment.

---

## 1. Overall Project Flow (Q1 → Q4)

```mermaid
flowchart TB
    subgraph DEV["Development"]
        A[index.html<br/>Web Application] --> B[Dockerfile]
        B --> C[Local Docker Build<br/>devops-lab-image]
    end

    subgraph Q1["Q1: Containerize"]
        C --> D[docker run -p 8080:80]
        D --> E[Verify in Browser<br/>localhost:8080]
    end

    subgraph Q2["Q2: CI/CD Pipeline"]
        F[Push Code to GitHub] --> G{Trigger on Push}
        G --> H[GitHub Actions / Azure DevOps]
        H --> I[Checkout Source]
        I --> J[Docker Build]
        J --> K[Build Success Message]
    end

    subgraph Q3["Q3: Terraform (AWS)"]
        L[terraform init] --> M[terraform plan]
        M --> N[terraform apply]
        N --> O[Resource Group]
        N --> P[VPC / Virtual Network]
        N --> Q[S3 / Storage Account]
        O & P & Q --> R[Verify in AWS Console / CLI]
    end

    subgraph Q4["Q4: ECR Deployment"]
        S[Build Docker Image] --> T[Login to AWS ECR]
        T --> U[Tag Image with ECR URI]
        U --> V[docker push → ECR]
        V --> W[Pull on Target Environment]
        W --> X[docker run -p 8081:80]
        X --> Y[Verify in Browser<br/>localhost:8081]
    end

    A --> F
    C --> S
    E --> F
    K --> L
    R --> S

    style DEV fill:#1e3a5f,color:#fff
    style Q1 fill:#0ea5e9,color:#fff
    style Q2 fill:#8b5cf6,color:#fff
    style Q3 fill:#f59e0b,color:#000
    style Q4 fill:#22c55e,color:#000
```

---

## 2. Q1 — Docker Web Application Flow

```mermaid
flowchart LR
    A[Create index.html] --> B[Write Dockerfile<br/>nginx:alpine]
    B --> C[docker build -t devops-lab-image .]
    C --> D[docker run -d -p 8080:80]
    D --> E[Browser: localhost:8080]
    D --> F[docker ps / docker images]

    style A fill:#e0f2fe
    style E fill:#dcfce7
    style F fill:#fef9c3
```

---

## 3. Q2 — CI/CD Pipeline Flow

```mermaid
flowchart TB
    A[Developer pushes code] --> B{Branch: main / master?}
    B -->|Yes| C[Pipeline Triggered]
    B -->|No| Z[No pipeline run]

    C --> D[Source Code Checkout]
    D --> E[Set up Docker Buildx]
    E --> F[Docker Image Build<br/>devops-lab-image:latest]
    F --> G[Display Build Success Message]

    subgraph PIPELINES["Pipeline Options"]
        H[GitHub Actions<br/>.github/workflows/ci-cd.yml]
        I[Azure DevOps<br/>azure-pipelines.yml]
    end

    C --> H
    C --> I

    style G fill:#dcfce7
    style Z fill:#fee2e2
```

---

## 4. Q3 — Terraform Infrastructure Flow

```mermaid
flowchart TB
    A[main.tf + variables.tf] --> B[terraform init<br/>Download AWS Provider]
    B --> C[terraform plan<br/>Preview changes]
    C --> D{Approve?}
    D -->|Yes| E[terraform apply]
    D -->|No| F[Stop / Modify config]

    E --> G[aws_resourcegroups_group<br/>Resource Group]
    E --> H[aws_vpc<br/>Virtual Network]
    E --> I[aws_s3_bucket<br/>Storage Account]

    G & H & I --> J[Verify in AWS]
    J --> K[aws resource-groups list-groups]
    J --> L[aws ec2 describe-vpcs]
    J --> M[aws s3 ls]

    style E fill:#dcfce7
    style F fill:#fee2e2
```

---

## 5. Q4 — ECR Deployment Flow

```mermaid
flowchart TB
    A[Local Docker Image<br/>devops-lab-image] --> B[Create ECR Repository<br/>devops-lab-image]
    B --> C[aws ecr get-login-password<br/>docker login]
    C --> D[docker tag → ECR URI]
    D --> E[docker push]
    E --> F[(AWS ECR Registry)]

    F --> G[Target Environment / Another System]
    G --> H[docker pull from ECR]
    H --> I[docker run -p 8081:80]
    I --> J[Browser: localhost:8081]
    I --> K[docker ps]

    E --> L[Screenshot: Pushed Image]
    J --> M[Screenshot: Deployed App]
    A --> N[Screenshot: Commands Used]

    style F fill:#ff9900,color:#000
    style J fill:#dcfce7
    style L fill:#fef9c3
    style M fill:#fef9c3
    style N fill:#fef9c3
```

---

## 6. Simplified Linear Flow (For Presentation)

```mermaid
flowchart LR
    A[Code] --> B[Docker Build]
    B --> C[Run Locally :8080]
    B --> D[CI/CD on Push]
    D --> E[Terraform AWS Infra]
    B --> F[Push to ECR]
    F --> G[Pull & Run :8081]
    G --> H[Live App]

    style A fill:#1e3a5f,color:#fff
    style H fill:#22c55e,color:#000
```

---

## How to View This Flowchart

| Method | Steps |
|--------|--------|
| **Cursor / VS Code** | Open this file → Markdown Preview (`Ctrl+Shift+V`) |
| **GitHub** | Push repo → open `PROJECT-FLOWCHART.md` (Mermaid renders automatically) |
| **Browser** | Open `PROJECT-FLOWCHART.html` in Chrome/Edge |

---

## Key Files in Each Phase

| Phase | Files |
|-------|-------|
| Q1 | `index.html`, `Dockerfile` |
| Q2 | `.github/workflows/ci-cd.yml`, `azure-pipelines.yml` |
| Q3 | `terraform/main.tf`, `variables.tf`, `outputs.tf` |
| Q4 | `scripts/deploy-ecr.ps1`, `scripts/deploy-ecr.sh` |
