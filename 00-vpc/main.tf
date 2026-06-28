module "vpc" {
  #source = "git::https://github.com/srinivasarenee/terraform-aws-vpc.git?ref=main"
  source      = "../../terraform-aws-vpc"
  cidr_block  = var.cidr_block
  project     = var.project
  environment = var.environment
  vpc_tags    = var.vpc_tags
  igw_tags    = var.igw_tags
}

