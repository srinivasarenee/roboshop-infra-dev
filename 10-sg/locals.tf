locals {

  common_tags = {
    Project     = var.project
    Environemnt = var.environment
    Terraform   = true

  }
  sg_final_tags = merge(
    local.common_tags,

    var.sg_tags

  )
  vpc_id = data.aws_ssm_parameter.vpc_id.value
}
  