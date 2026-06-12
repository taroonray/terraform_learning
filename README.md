# Terraform Learning

![Terraform + Floci Local AWS Setup](assets/system_design.png)

Learning Terraform using Floci — a free, open-source local AWS emulator.

## Prerequisites

- Docker
- Terraform CLI
- AWS CLI (for verifying resources)

## Setup

### 1. Start Floci (with UI)

Clone and run the Floci UI repo, which includes the core emulator:

```bash
git clone https://github.com/floci-io/floci-ui.git
cd floci-ui
docker compose up -d
```

This starts:
- Floci core (AWS emulator) on http://localhost:4566
- Floci API backend on http://localhost:3001
- Floci UI (visual console) on http://localhost:3000

### 2. Verify Floci is running

```bash
curl http://localhost:4566/_floci/health
```

### 3. Run Terraform

```bash
cd terraform_learning
terraform init
terraform plan
terraform apply
```

### 4. Browse resources

Open http://localhost:3000 to see your resources in the Floci UI.

## Without the UI (lightweight)

If you only need the core emulator:

```bash
docker run -d --name floci \
  -p 4566:4566 \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -e FLOCI_DEFAULT_REGION=us-east-1 \
  -u root \
  floci/floci:latest
```

## Verify resources via CLI

```bash
aws --endpoint-url=http://localhost:4566 s3 ls
aws --endpoint-url=http://localhost:4566 dynamodb list-tables
```
