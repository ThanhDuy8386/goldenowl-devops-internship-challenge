output "ecr_repository_url" {
  description = "Full URL of the Amazon ECR repository"
  value       = aws_ecr_repository.app.repository_url
}

output "ecr_repository_name" {
  description = "Name of the Amazon ECR repository"
  value       = aws_ecr_repository.app.name
}

output "github_actions_role_arn" {
  description = "IAM Role ARN assumed by GitHub Actions via OIDC"
  value       = aws_iam_role.github_actions.arn
}

output "acm_validation_records" {
  description = "CNAME record(s) to add in GoDaddy DNS to validate the ACM certificate"
  value = [
    for dvo in aws_acm_certificate.app.domain_validation_options : {
      name  = dvo.resource_record_name
      type  = dvo.resource_record_type
      value = dvo.resource_record_value
    }
  ]
}

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer (target for GoDaddy CNAME)"
  value       = aws_lb.app.dns_name
}

output "ecs_cluster_name" {
  description = "Name of the ECS cluster"
  value       = aws_ecs_cluster.main.name
}

output "ecs_service_name" {
  description = "Name of the ECS service"
  value       = aws_ecs_service.app.name
}

output "app_url" {
  description = "Public HTTPS URL of the deployed application"
  value       = "https://${var.domain_name}"
}
