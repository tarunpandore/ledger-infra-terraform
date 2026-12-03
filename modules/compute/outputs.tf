output "app_instance_id" {
  value = aws_instance.app.id
}

output "app_private_ip" {
  value = aws_instance.app.private_ip
}

output "app_sg_id" {
  value = aws_security_group.app.id
}

output "artifacts_bucket_name" {
  value = aws_s3_bucket.artifacts.bucket
}

output "iam_role_arn" {
  value = aws_iam_role.app.arn
}
