output "vpc_id" {
  value = module.vpc.vpc_id
}

output "db_password" {
  value     = data.aws_ssm_parameter.db_password
  sensitive = true
}