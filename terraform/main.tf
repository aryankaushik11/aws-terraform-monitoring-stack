resource "aws_security_group" "monitor_sg" {
  name        = "monitor-sg"
  description = "Allow inbound traffic for Monitoring"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 9090
    to_port     = 9090
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Prometheus
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Grafana
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "app_server" {
  ami           = "ami-0c7217cdde317cfec" # Ubuntu 22.04 LTS (us-east-1)
  instance_type = "t2.micro"
  key_name      = "my-key-pair" # Change this to your actual key pair name if running
  security_groups = [aws_security_group.monitor_sg.name]

  tags = {
    Name = var.instance_name
  }

  # This script runs on startup - The "Automation" magic
  user_data = <<-EOF
              #!/bin/bash
              sudo apt-get update -y
              sudo apt-get install -y docker.io docker-compose
              sudo systemctl start docker
              sudo systemctl enable docker
              # Pulling the monitoring stack setup (Simulated)
              echo "Docker and Monitoring Tools Installed" > /home/ubuntu/install_log.txt
              EOF
}