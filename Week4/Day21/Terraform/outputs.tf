
output "primary_bucket_name" {
  description = "Name of the primary backup bucket"
  value       = aws_s3_bucket.primary.bucket
}

output "primary_bucket_arn" {
  description = "ARN of the primary backup bucket"
  value       = aws_s3_bucket.primary.arn
}

output "dr_bucket_name" {
  description = "Name of the disaster recovery bucket"
  value       = aws_s3_bucket.dr.bucket
}

output "dr_bucket_arn" {
  description = "ARN of the disaster recovery bucket"
  value       = aws_s3_bucket.dr.arn
}

output "primary_region" {
  value = var.primary_region
}

output "dr_region" {
  value = var.dr_region
}
