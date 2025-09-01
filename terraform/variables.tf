variable "instance_name" {
  description = "Name of the EC2 instance"
  type        = string
  default     = "todo"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "ubuntu_owner_id" {
  description = "Canonical owner ID for Ubuntu AMIs"
  type        = string
  default     = "099720109477"
}

variable "ubuntu_version_filter" {
  description = "AMI name filter for Ubuntu"
  type        = string
  default     = "ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"
}
