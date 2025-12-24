output "web_public_ip" {
  value = aws_instance.web.public_ip
}

# WHY:
# Terraform apply नंतर important info show होतो
# Ansible / SSH / Monitoring साठी use होतो
