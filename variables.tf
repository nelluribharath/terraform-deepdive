data "aws_ssm_parameter" "db_password" {
  name = "/${terraform.workspace}/db/password"
}
