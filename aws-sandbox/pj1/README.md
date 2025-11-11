# AWS Sandbox Project 1

This is a sample pipe that use EventBridge.  
Detect changes in DynamoDB with EventBridge and forward them to Lambda.


## Setup

```bash
terraform init
terraform plan
terraform apply
```

## Structure

- `provider.tf` - AWS provider configuration
- `main.tf` - Main resource definitions
- `variables.tf` - Variable definitions
- `outputs.tf` - Output definitions

