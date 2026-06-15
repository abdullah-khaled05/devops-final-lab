# Deploy to New AWS Account (276846898099) + GitHub (malahakhan)

## GitHub Status

Code was pushed to:

**https://github.com/abdullah-khaled05/devops-final-lab**

GitHub CLI on this machine is logged in as `abdullah-khaled05`, not `malahakhan`, so the repo could not be created directly under `malahakhan`.

### To get `malahakhan/devops-final-lab`

**Option A — Fork (easiest)**

1. Log into GitHub as **malahakhan**
2. Open: https://github.com/abdullah-khaled05/devops-final-lab
3. Click **Fork** → create `malahakhan/devops-final-lab`

**Option B — Create fresh under malahakhan**

1. Log into GitHub as **malahakhan**
2. Create empty public repo: `devops-final-lab`
3. Run:
   ```powershell
   gh auth login
   cd "C:\PROJECTS\devops final lab"
   git remote set-url origin https://github.com/malahakhan/devops-final-lab.git
   git push -u origin main
   ```

---

## AWS Status

Target account: **276846898099**  
Target profile: **Malaha Khan**  
Region: **us-east-1**  
S3 bucket: **myunique-devops-lab-2026**

The profile `Malaha Khan` is **not configured on this machine**. Only the `default` profile exists (account `116137269069`).

### Configure AWS profile (required once)

```powershell
aws configure --profile "Malaha Khan"
```

Enter access key, secret key, and region `us-east-1` for account **276846898099**.

Verify:

```powershell
aws sts get-caller-identity --profile "Malaha Khan"
```

Expected account: `276846898099`

Copy Terraform variables:

```powershell
cd "C:\PROJECTS\devops final lab\terraform"
copy terraform.tfvars.example terraform.tfvars
```

---

## Run Deployment (after AWS profile is configured)

### Q3 — Terraform

```powershell
cd "C:\PROJECTS\devops final lab\terraform"
terraform init
terraform plan
terraform apply
```

### Q4 — ECR

```powershell
cd "C:\PROJECTS\devops final lab\scripts"
.\deploy-ecr.ps1 -AwsRegion us-east-1 -AwsAccountId 276846898099 -AwsProfile "Malaha Khan" -HostPort 8081
```

Verify: http://localhost:8081

---

## Project config already updated

| Setting | Value |
|---------|-------|
| S3 bucket | `myunique-devops-lab-2026` |
| AWS profile in Terraform | `Malaha Khan` |
| ECR script profile param | `-AwsProfile "Malaha Khan"` |
| Git author | malahakhan / malahakhan7@gmail.com |
