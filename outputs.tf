output "vpc_id" {
  value = module.network.vpc_id
}

output "public_subnet_ids" {
  value = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.network.private_subnet_ids
}

output "alb_sg_id" {
  value = module.network.alb_sg_id
}

output "app_sg_id" {
  value = module.compute.app_sg_id
}

output "app_instance_id" {
  value = module.compute.app_instance_id
}

output "app_private_ip" {
  value = module.compute.app_private_ip
}

output "artifacts_bucket_name" {
  value = module.compute.artifacts_bucket_name
}

output "iam_role_arn" {
  value = module.compute.iam_role_arn
}
