variable "region" {
  description = "aws region where all the resoureces are deplyoed"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "admin_ip" {
  description = "Admin IP address for SSH access"
  type        = string

}

variable "key_name" {
  description = "Key pair name for SSH access"
  type        = string
  default     = "localhai-key"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "localhai"
}

variable "public_key_path" {
  description = "Path to the SSH public key"
  type        = string
  default     = "~/.ssh/local-hai.pub"
}

variable "private_key_path" {
  description = "Path to the SSH private key (used in the Ansible inventory)"
  type        = string
  default     = "~/.ssh/local-hai"
}