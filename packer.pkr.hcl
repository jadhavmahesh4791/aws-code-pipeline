packer {
  required_plugins {
    amazon = {
      source  = "github.com/hashicorp/amazon"
      version = "~> 1.2.8"
    }
  }
}

variable "aws_region" {
  type    = string
  default = "us-east-1"
}
 
source "amazon-ebs" "example" {
  ami_name      = "golden-image-${formatdate("YYYYMMDDHHmmss", timestamp())}"
  instance_type = "t2.micro"
  region        = var.aws_region
  source_ami_filter {
    filters = {
      name                = "amzn2-ami-hvm-*-x86_64-gp2"
      root-device-type    = "ebs"
      virtualization-type = "hvm"
    }
    most_recent = true
    owners      = ["137112412989"] # AWS Account ID for Amazon Linux AMIs
  }
  ssh_username = "ec2-user"
}

build {
  sources = ["source.amazon-ebs.example"]
  provisioner "shell" {
    inline = [
      "sudo yum update -y",
      "sudo yum install -y git"
    ]
  }
}
