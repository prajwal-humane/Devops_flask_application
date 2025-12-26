variable "aws_region" { type = string default = "ap-south-1" }
variable "project"    { type = string default = "flask-mysql" }

variable "tools_instance_type" { type = string default = "t3.medium" }
variable "key_name"            { type = string default = "your-keypair-name" }
