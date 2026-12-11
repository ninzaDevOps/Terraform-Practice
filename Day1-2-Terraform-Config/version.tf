#aws Provider version
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">4.0.0"
    }
  }
}

#terraform version
terraform {
  required_version = ">= 1.3.0"
}
