variable "aws_region" {
  description = "AWS region for the DevOps project"
  type        = string
  default     = "ap-southeast-2"
}

variable "ami_id" {
  description = "Ubuntu AMI ID"
  type        = string
  default     = "ami-0b987af074c2b722b"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "availability_zone" {
  description = "AWS availability zone"
  type        = string
  default     = "ap-southeast-2b"
}

variable "subnet_id" {
  description = "EC2 subnet ID"
  type        = string
  default     = "subnet-05c4244bbb144c3f8"
}

variable "security_group_ids" {
  description = "Security groups attached to EC2"
  type        = list(string)
  default     = ["sg-0957a300cbee5ad9e"]
}

variable "private_ip" {
  description = "Private IP address for EC2"
  type        = string
  default     = "172.31.38.58"
}

variable "key_name" {
  description = "EC2 SSH key pair name"
  type        = string
  default     = "devops-project-key"
}
variable "root_volume_size" {
  description = "Root EBS volume size in GB"
  type        = number
  default     = 8
}

variable "root_volume_type" {
  description = "Root EBS volume type"
  type        = string
  default     = "gp3"
}

variable "root_volume_iops" {
  description = "Root EBS volume IOPS"
  type        = number
  default     = 3000
}

variable "root_volume_throughput" {
  description = "Root EBS volume throughput in MB/s"
  type        = number
  default     = 125
}

variable "root_volume_encrypted" {
  description = "Enable root EBS volume encryption"
  type        = bool
  default     = false
}
