variable "aws_region" {
  default = "eu-west-2"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  default     = "ami-0f4f4482537714bd9" # Latest Amazon Linux 2 AMI for eu-west-2 as of June 2025
}

variable "instance_type" {
  default = "t2.micro"
}
