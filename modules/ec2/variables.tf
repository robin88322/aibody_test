variable "ami" {}
variable "instance_type" {}
variable "subnet_id" {}
variable "env" {}
variable "user_data" {
    type    = string
    default = ""
}
variable "iam_instance_profile" {
    default = null
    }
variable "instance_application" {}
