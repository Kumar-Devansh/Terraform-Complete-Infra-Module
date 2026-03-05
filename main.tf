module "dev-infra" {
    source = "./infra-app"
    env = "dev"
    bucket_name = "infra-app-bucket-dev-001"
    instance_count = 1
    instance_type = "t3.micro"
    ec2_ami_id = "ami-06e3c045d79fd65d9"
    hash_key = "StudentID"
}

module "prd-infra" {
    source = "./infra-app"
    env = "prd"
    bucket_name = "infra-app-bucket-prd-001"
    instance_count = 2
    instance_type = "t3.micro"
    ec2_ami_id = "ami-06e3c045d79fd65d9"
    hash_key = "StudentID"
}

module "stg-infra" {
    source = "./infra-app"
    env = "stg"
    bucket_name = "infra-app-bucket-stg-001"
    instance_count = 1
    instance_type = "t3.micro"
    ec2_ami_id = "ami-06e3c045d79fd65d9"
    hash_key = "StudentID"
}


