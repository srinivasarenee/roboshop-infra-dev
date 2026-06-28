variable "cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}
variable "project" {
  type    = string
  default = "roboshop"

}
variable "environment" {
  type    = string
  default = "dev"

}

variable "vpc_tags" {

  type = map(string)
  default = {
    "BusinessLine" = "Transmission"
  }
}
variable "igw_tags" {

  type = map(string)
  default = {
    "BusinessLine" = "Transmission"
  }
}