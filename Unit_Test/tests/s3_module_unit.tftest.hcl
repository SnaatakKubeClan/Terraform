# Mock AWS provider so unit tests run offline without AWS credentials or real cloud cost
mock_provider "aws" {}

variables {
  bucket_name = "kubeclan-otms-tfstate-dev"
  environment = "dev"
  application = "otms"
  owner       = "kubeclan"
}

run "valid_dev_bucket_plan" {
  command = plan

  assert {
    condition     = aws_s3_bucket.this.bucket == "kubeclan-otms-tfstate-dev"
    error_message = "Bucket name did not match expected input."
  }

  assert {
    condition     = aws_s3_bucket.this.tags["Environment"] == "dev" && aws_s3_bucket.this.tags["Application"] == "otms"
    error_message = "Standard KubeClan tags were not applied properly."
  }

  assert {
    condition     = aws_s3_bucket_public_access_block.this.block_public_acls == true && aws_s3_bucket_public_access_block.this.restrict_public_buckets == true
    error_message = "Public access block must remain strictly enabled."
  }
}

run "valid_qa_mock_apply" {
  command = apply

  variables {
    bucket_name       = "kubeclan-otms-tfstate-qa"
    environment       = "qa"
    enable_versioning = true
  }

  assert {
    condition     = output.bucket_name == "kubeclan-otms-tfstate-qa"
    error_message = "Output bucket_name mismatch for QA."
  }

  assert {
    condition     = output.versioning_status == "Enabled"
    error_message = "Bucket versioning should be Enabled by default."
  }
}

run "reject_invalid_environment" {
  command = plan

  variables {
    environment = "sandbox"
  }

  expect_failures = [
    var.environment,
  ]
}

run "reject_invalid_bucket_name" {
  command = plan

  variables {
    bucket_name = "Invalid_Bucket_CAPS"
  }

  expect_failures = [
    var.bucket_name,
  ]
}
