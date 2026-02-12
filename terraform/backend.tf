terraform {
  backend "s3" {
    bucket         = "project-bedrock-tf-state-alt-soe-025-0284"
    key            = "project-bedrock/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "project-bedrock-terraform-locks"
    encrypt        = true
  }
}
