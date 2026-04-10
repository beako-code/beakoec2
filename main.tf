# This is the main configuration of the EC2 project

module "ec2_nginx" {
  source = "./modules/ec2"

  instance_type = var.instance_type
  ami_id        = var.ami_id
  key_name      = var.key_name
  volume_size   = var.volume_size
}