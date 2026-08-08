provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "test_bucket" {
  bucket = "enterprise-test-automation-bucket"
  acl    = "private"
}

resource "aws_ec2_instance" "test_instance" {
  ami           = "ami-0c55b159cbfafe1f0" # Replace with a valid AMI ID
  instance_type = "t2.micro"

  tags = {
    Name = "EnterpriseTestInstance"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.test_bucket.bucket
}

output "instance_id" {
  value = aws_ec2_instance.test_instance.id
}