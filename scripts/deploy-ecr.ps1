# Push Docker image to AWS ECR and run on another host
param(
    [Parameter(Mandatory = $true)]
    [string]$AwsRegion,

    [Parameter(Mandatory = $true)]
    [string]$AwsAccountId,

    [string]$AwsProfile = "Malaha Khan",

    [string]$RepositoryName = "devops-lab-image",
    [string]$ImageTag = "latest",
    [int]$HostPort = 8080
)

$ErrorActionPreference = "Stop"
$AwsCli = @("aws")
if ($AwsProfile) { $AwsCli += @("--profile", $AwsProfile) }
$EcrUri = "$AwsAccountId.dkr.ecr.$AwsRegion.amazonaws.com"
$FullImage = "$EcrUri/${RepositoryName}:$ImageTag"

Write-Host "=== Step 1: Create ECR repository (if missing) ==="
$repoCheck = & $AwsCli[0] @($AwsCli[1..($AwsCli.Length-1)]) ecr describe-repositories --repository-names $RepositoryName --region $AwsRegion 2>&1
if ($LASTEXITCODE -ne 0) {
    & $AwsCli[0] @($AwsCli[1..($AwsCli.Length-1)]) ecr create-repository --repository-name $RepositoryName --region $AwsRegion | Out-Null
}

Write-Host "=== Step 2: Authenticate Docker to ECR ==="
& $AwsCli[0] @($AwsCli[1..($AwsCli.Length-1)]) ecr get-login-password --region $AwsRegion | docker login --username AWS --password-stdin $EcrUri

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
