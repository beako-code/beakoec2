# The public ip of the instance

output "instance_public_ip" {
  value = aws_instance.nginx.public_ip
}