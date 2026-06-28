


output "vpc_id" {
  value     = data.aws_ssm_parameter.vpc_id.value
  sensitive = true
}

output "sg_id" {
  value = module.sg

}