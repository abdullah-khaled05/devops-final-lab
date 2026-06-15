# Push Docker image to AWS ECR and run on another host
param(
    [Parameter(Mandatory = $true)]
    [string]$AwsRegion,

    [Parameter(Mandatory = $true)]
    [string]$AwsAccountId,

    [string]$RepositoryName = "devops-lab-image",
    [string]$ImageTag = "latest",
    [int]$HostPort = 8080
)

$ErrorActionPreference = "Stop"
$EcrUri = "$AwsAccountId.dkr.ecr.$AwsRegion.amazonaws.com"
$FullImage = "$EcrUri/${RepositoryName}:$ImageTag"

Write-Host "=== Step 1: Create ECR repository (if missing) ==="
$repoCheck = aws ecr describe-repositories --repository-names $RepositoryName --region $AwsRegion 2>&1
if ($LASTEXITCODE -ne 0) {
    aws ecr create-repository --repository-name $RepositoryName --region $AwsRegion | Out-Null
}

Write-Host "=== Step 2: Authenticate Docker to ECR ==="
aws ecr get-login-password --region $AwsRegion | docker login --username AWS --password-stdin $EcrUri

Write-Host "=== Step 3: Build and tag image ==="
docker build -t devops-lab-image:$ImageTag ..
docker tag devops-lab-image:$ImageTag $FullImage

Write-Host "=== Step 4: Push image to ECR ==="
docker push $FullImage

Write-Host "=== Step 5: Pull and run (simulated second environment) ==="
docker pull $FullImage
docker rm -f devops-lab-ecr 2>$null
docker run -d --name devops-lab-ecr -p ${HostPort}:80 $FullImage

Write-Host ""
Write-Host "Deployment complete."
Write-Host "Open browser: http://localhost:$HostPort"
Write-Host "ECR image: $FullImage"
