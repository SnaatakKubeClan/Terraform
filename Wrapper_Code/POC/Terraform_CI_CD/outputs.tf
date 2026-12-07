output "poc_bucket_name" {
  value = aws_s3_bucket.poc.id
}

output "poc_bucket_arn" {
  value = aws_s3_bucket.poc.arn
}
