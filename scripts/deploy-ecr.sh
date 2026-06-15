#!/usr/bin/env bash
set -euo pipefail

AWS_REGION="${1:?Usage: ./deploy-ecr.sh <aws-region> <aws-account-id>}"
AWS_ACCOUNT_ID="${2:?Usage: ./deploy-ecr.sh <aws-region> <aws-account-id>}"
REPOSITORY_NAME="${3:-devops-lab-image}"
IMAGE_TAG="${4:-latest}"
HOST_PORT="${5:-8080}"

ECR_URI="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"
FULL_IMAGE="${ECR_URI}/${REPOSITORY_NAME}:${IMAGE_TAG}"

echo "=== Step 1: Create ECR repository (if missing) ==="
aws ecr describe-repositories --repository-names "${REPOSITORY_NAME}" --region "${AWS_REGION}" 2>/dev/null \
  || aws ecr create-repository --repository-name "${REPOSITORY_NAME}" --region "${AWS_REGION}"

echo "=== Step 2: Authenticate Docker to ECR ==="
aws ecr get-login-password --region "${AWS_REGION}" \
  | docker login --username AWS --password-stdin "${ECR_URI}"

echo "=== Step 3: Build and tag image ==="
docker build -t "devops-lab-image:${IMAGE_TAG}" ..
docker tag "devops-lab-image:${IMAGE_TAG}" "${FULL_IMAGE}"

echo "=== Step 4: Push image to ECR ==="
docker push "${FULL_IMAGE}"

echo "=== Step 5: Pull and run (simulated second environment) ==="
docker pull "${FULL_IMAGE}"
docker rm -f devops-lab-ecr 2>/dev/null || true
docker run -d --name devops-lab-ecr -p "${HOST_PORT}:80" "${FULL_IMAGE}"

echo ""
echo "Deployment complete."
echo "Open browser: http://localhost:${HOST_PORT}"
echo "ECR image: ${FULL_IMAGE}"
