module "compute" {
  source = "../../"

  ami_id        = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"

  subnet_id = "subnet-123456"
  vpc_id    = "vpc-123456"

  key_name   = "my-key"
  environment = "dev"
}