terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      # Capped at the last release before the HashiCorp release secret theft
      # of 2026-12-05 (skyscrapers/platform#3120). Raise only once that issue
      # says the caps can be lifted.
      version = "~> 6.0, <= 6.75.0"
      configuration_aliases = [
        aws.source,
        aws.target,
      ]
    }
  }
}

data "aws_vpc" "source" {
  provider = aws.source
  id       = var.source_vpc_id
}

data "aws_vpc" "target" {
  provider = aws.target
  id       = var.target_vpc_id
}
