#Moniter server : Nagios dashboard, just by me

resource "aws_security_group" "monitor" {
  name        = "${var.project_name}-monitor"
  description = "Security group for Nagios monitor server"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Nagios web UI for admin"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.admin_ip]
  }
  ingress {
    description = "SSH from admin"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_ip]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.project_name}-monitor-sg" }


}

#App server : public website, plus checks from nagios server
resource "aws_security_group" "app" {
  name        = "${var.project_name}-app"
  description = "Security group for app server"
  vpc_id      = aws_vpc.main.id

  ingress {

    description = "HTTP access from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description     = "Allow ICMP from monitoring server"
    protocol        = "icmp"
    from_port       = 8
    to_port         = -1
    security_groups = [aws_security_group.monitor.id]
  }

  ingress {
    description     = "Ping from monitor server"
    from_port       = -1
    to_port         = -1
    protocol        = "icmp"
    security_groups = [aws_security_group.monitor.id]
  }

  ingress {

    description = "SSH from admin"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_ip]
  }

  ingress {
    description     = "NRPE from monitor server"
    from_port       = 5666
    to_port         = 5666
    protocol        = "tcp"
    security_groups = [aws_security_group.monitor.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.project_name}-sg-app" }
}

# DB server: reachable only from the app server (and monitored by Nagios)
resource "aws_security_group" "db" {
  name        = "${var.project_name}-db"
  description = "PostgreSQL database server"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "PostgreSQL from app server only"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.app.id]
  }

  ingress {
    description = "SSH from admin"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_ip]
  }

  ingress {
    description     = "NRPE from monitor server"
    from_port       = 5666
    to_port         = 5666
    protocol        = "tcp"
    security_groups = [aws_security_group.monitor.id]
  }

  ingress {
    description     = "Ping from monitor server"
    from_port       = -1
    to_port         = -1
    protocol        = "icmp"
    security_groups = [aws_security_group.monitor.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.project_name}-sg-db" }
}