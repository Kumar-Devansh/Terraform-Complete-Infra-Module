# key-pair for login

resource "aws_key_pair" "my_key" {
    key_name   = "${var.env}-infra-app-key"
    public_key = file("terra-ec2-key.pub")

    tags = {
        Environment = var.env
    }
    
}

# VPC & Security Group

# data "aws_vpc" "default" {
#   default = true
# }

resource "aws_security_group" "my_security_group" {
  name = "${var.env}-infra-app-sg"
  description = "This will add a TF generated security group to the default VPC"
  vpc_id = module.vpc.vpc_id                                       # data.aws_vpc.default.id # Interpolation 

    # inbound rule 
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "SSH Open"
    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "HTTP Open"
    }
    #outbound rule 
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        description = "All access outbound open "
    }

  tags = {
    Name = "${var.env}-infra-app-sg"
  }

}

 # ec2 instance

    resource "aws_instance" "my_ec2_instance" {
        count = var.instance_count

        depends_on = [ aws_security_group.my_security_group, aws_key_pair.my_key ] # to ensure that the security group and key pair are created before the EC2 instance

        key_name = aws_key_pair.my_key.key_name
        subnet_id = module.vpc.public_subnets[0] # to launch the instance in the first public subnet of the VPC
        vpc_security_group_ids = [aws_security_group.my_security_group.id]
        instance_type = var.instance_type  
        ami = var.ec2_ami_id

        root_block_device {
            volume_size = var.env == "prd" ? 20 : 10
            volume_type = "gp2"
        }

        tags = {
            Name = "${var.env}-infra-app-ec2-instance"
            Environment = var.env
        }
    }




