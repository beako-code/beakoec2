# This is the SG
resource "aws_security_group" "nginx_sg" {
  name        = "nginx_sg"
  description = "Allow HTTP and HTTPS"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# This is my instance

resource "aws_instance" "beako-nginx" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  security_groups = [aws_security_group.nginx_sg.name]

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              amazon-linux-extras install nginx1 -y
              systemctl start nginx
              systemctl enable nginx

              cat <<'HTML' > /usr/share/nginx/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Beatrice Supremacy</title>
<style>
  body {
    background: linear-gradient(135deg, #ffc0cb, #ff69b4);
    font-family: Arial, sans-serif;
    text-align: center;
    color: white;
    margin: 0;
    padding: 0;
  }

  .container {
    padding: 50px;
  }

  h1 {
    font-size: 3em;
  }

  .card {
    background: rgba(255,255,255,0.2);
    border-radius: 20px;
    padding: 30px;
    margin: 20px auto;
    max-width: 600px;
    backdrop-filter: blur(10px);
  }

  .sparkle {
    font-size: 2em;
  }

  footer {
    margin-top: 40px;
    font-size: 0.9em;
    opacity: 0.8;
  }
</style>
</head>
<body>

<div class="container">
  <h1> Beatrice is Perfection </h1>

  <div class="card">
    <p class="sparkle">✨ tiny, elegant, and absolutely adorable ✨</p>
    <p>
      Beatrice is a teensy weensy.
      every "I suppose" carries godly levels of charm
    </p>
  </div>

  <div class="card">
    <h2>Reasons She’s the Best</h2>
    <ul style="list-style:none; padding:0;">
      <li>🌸 smol but strong</li>
      <li>🌸 cute twin drills</li>
      <li>🌸 tsundere</li>
      <li>🌸 proteccs library</li>
      <li>🌸 secretly soft (but don’t tell her)</li>
    </ul>
  </div>

  <div class="card">
    <h2>Important Message</h2>
    <p>
      if you are reading this, your Terraform worked perfectly,
      and your taste is impeccable.
    </p>
  </div>

  <footer>
    Built with Terraform, powered by Nginx!
    beako-code
  </footer>
</div>

</body>
</html>
HTML

              EOF

  tags = {
    Name = "beatrice-nginx-server"
  }

 lifecycle {
    create_before_destroy = true
 }

}

# This is EBS

resource "aws_ebs_volume" "extra" {
  availability_zone = aws_instance.nginx.availability_zone
  size              = var.volume_size

  tags = {
    Name = "extra-volume"
  }

 lifecycle {
    create_before_destroy = true
 }
}

# This is the volume attachment

resource "aws_volume_attachment" "attach" {
  device_name = "/dev/xvdf"
  volume_id   = aws_ebs_volume.extra.id
  instance_id = aws_instance.nginx.id
}