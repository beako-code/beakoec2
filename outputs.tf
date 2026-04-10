# This is the public ip

output "public_ip" {
  value = module.ec2_nginx.instance_public_ip
}