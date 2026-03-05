variable "env" {
  description = "This is the environment for my infra"
  type = string
}

variable "bucket_name" {
  description = "This is the bucket name of the S3 bucket for my infra"
  type = string
  
}

variable "instance_count" {
  description = "This is the no. of ec2 instances"
    type = number
}

variable "instance_type" {
  description = "This is the instance type for my ec2 infra"
  type = string
}

variable "ec2_ami_id" {
  description = "This is the AMI ID for the EC2 instances"
  type = string
}

variable "hash_key" {
  description = "This is hash key for my dynamodb infra"
    type = string
}