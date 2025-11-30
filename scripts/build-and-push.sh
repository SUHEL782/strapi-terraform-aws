#!/usr/bin/env bash
set -euo pipefail

# Example script: build Docker image and push to ECR
# Edit the variables below before running
REPO_URL="<account>.dkr.ecr.<region>.amazonaws.com/strapi-demo"
TAG="latest"

if [[ -z "$REPO_URL" ]]; then
  echo "Please set REPO_URL in this script before using"
  exit 1
fi

docker build -t ${REPO_URL}:${TAG} ./demo

echo "Image built: ${REPO_URL}:${TAG}"
# You might need to: aws ecr get-login-password | docker login ...
# docker push ${REPO_URL}:${TAG}
