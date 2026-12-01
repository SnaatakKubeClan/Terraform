variable "environment"   { type = string }
variable "application"   { type = string }
variable "owner"         { type = string }
variable "instance_name" { type = string }
variable "instance_type" { 
  type    = string
  default = "t3.micro" 
}
variable "ami_id"        { type = string }
variable "subnet_id"     { type = string }
variable "security_group_ids" {
  type    = list(string)
  default = []
}
variable "key_name" {
  description = "SSH key name (managed by network skeleton)"
  type        = string
  default     = null
}
variable "root_volume_size_gb" {
  type    = number
  default = 20
}
variable "root_volume_type" {
  type    = string
  default = "gp3"
}
variable "common_tags" {
  type    = map(string)
  default = {}
}
