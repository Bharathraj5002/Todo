resource "tls_private_key" "todo" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "aws_key_pair" "todo" {
  key_name   = var.instance_name
  public_key = tls_private_key.todo.public_key_openssh
}

resource "local_file" "todo_private_key" {
  content         = tls_private_key.todo.private_key_pem
  filename        = "${path.module}/${var.instance_name}.pem"
  file_permission = "0600"
}

data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "todo_sg" {
  name        = "${var.instance_name}-sg"
  description = "Allow HTTP, 8080, SSH"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow custom 8080"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.instance_name}-sg"
  }
}

data "aws_subnets" "default_vpc_subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = [var.ubuntu_owner_id]

  filter {
    name   = "name"
    values = [var.ubuntu_version_filter]
  }
}
resource "aws_instance" "todo" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = element(data.aws_subnets.default_vpc_subnets.ids, 0)
  vpc_security_group_ids = [aws_security_group.todo_sg.id]
  key_name               = aws_key_pair.todo.key_name

  # User data to install Docker on instance boot
  user_data = <<-EOF
              #!/bin/bash
              # Remove old Docker versions
              apt remove -y docker docker-engine docker.io containerd runc

              # Update package index and install prerequisites
              apt update
              apt install -y ca-certificates curl gnupg lsb-release

              # Add Docker GPG key
              mkdir -p /etc/apt/keyrings
              curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg

              # Set up Docker repository
              echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null

              # Update package index again
              apt update

              # Install Docker Engine, CLI, Buildx, Compose plugin
              apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

              # Start and enable Docker service
              systemctl start docker
              systemctl enable docker

              # Add current user to docker group
              usermod -aG docker ubuntu

              # Display Docker and Compose versions
              docker --version
              docker compose version
              EOF

  tags = {
    Name = var.instance_name
  }
}
