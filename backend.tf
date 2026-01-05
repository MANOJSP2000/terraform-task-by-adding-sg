terraform {
  backend "s3" {
    bucket         = "manoj-terraform-state-bucket"
    key            = "task/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }
}
