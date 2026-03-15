provider "aws" { region = "us-east-1" }

resource "aws_instance" "app_server" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
  tags = { Name = "devops-pipeline-server" }
}

resource "aws_s3_bucket" "artifacts" {
  bucket = "devops-pipeline-artifacts"
}