variable "aws_region" {
  description = "AWS region to deploy all resources"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefix used for naming AWS resources"
  type        = string
  default     = "goldenowl"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Two AZs required for the ALB"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the two public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "app_port" {
  description = "Port exposed by the Node.js container"
  type        = number
  default     = 3000
}

variable "domain_name" {
  description = "Custom domain or subdomain for HTTPS"
  type        = string
}

variable "github_repo" {
  description = "GitHub repository allowed to assume the OIDC deploy role"
  type        = string
}

variable "image_tag" {
  description = "Docker image tag in ECR to deploy on initial Terraform apply"
  type        = string
  default     = "initial"
}

variable "ecs_cpu" {
  description = "CPU units for the Fargate task (256 = 0.25 vCPU)"
  type        = number
  default     = 256
}

variable "ecs_memory" {
  description = "Memory in MiB for the Fargate task"
  type        = number
  default     = 512
}

variable "ecs_desired_count" {
  description = "Initial number of running Fargate tasks"
  type        = number
  default     = 1
}

variable "ecs_min_capacity" {
  description = "Minimum number of Fargate tasks for Auto Scaling"
  type        = number
  default     = 1
}

variable "ecs_max_capacity" {
  description = "Maximum number of Fargate tasks for Auto Scaling"
  type        = number
  default     = 2
}

variable "cpu_target_value" {
  description = "Target average CPU utilization (%) for Auto Scaling"
  type        = number
  default     = 50
}
