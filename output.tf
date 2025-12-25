output "alb_dns_url" {
  description = "Application Load Balancer DNS URL"
  value       = "http://${aws_lb.alb.dns_name}"
}