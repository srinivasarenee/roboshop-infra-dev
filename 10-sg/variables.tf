
variable "project" {
  type    = string
  default = "roboshop"

}
variable "environment" {
  type    = string
  default = "dev"

}

variable "sg_tags" {

  type = map(string)
  default = {
    "BusinessLine" = "Transmission"
  }
}
/*variable "sg_name" {
  type    = string
  default = "mongodb"
}*/
variable "sg_names" {
  type = list(any)
  default = [
    #database
    "mongodb", "redis", "mysql", "rabbitmq",

    #backend
    "catalogue", "user", "cart", "shipping", "payment",
    #backend alb
    "backend-alb",
    #frontend
    "forntend",
    #frontend alb
    "forntend-alb",
    #bastian
    "bastion",
    #vpn
    "openvpn"
  ]
}