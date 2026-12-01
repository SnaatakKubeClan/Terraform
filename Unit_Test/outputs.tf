output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.this.bucket
}

output "environment_tag" {
  description = "Environment tag applied to the bucket"
  value       = aws_s3_bucket.this.tags["Environment"]
}

output "versioning_status" {
  description = "Versioning status configured on the bucket"
  value       = aws_s3_bucket_versioning.this.versioning_configuration[0].status
}
