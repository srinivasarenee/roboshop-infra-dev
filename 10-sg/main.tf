module "sg" {
  count       = length(var.sg_names)
  source      = "../../terraform-aws-sg"
  project     = var.project
  environment = var.environment
  sg_name     = var.sg_names[count.index]
  vpc_id      = local.vpc_id
  sg_tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-${var.sg_names[count.index]}"
    },
    var.sg_tags

  )
}