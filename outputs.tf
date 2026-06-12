output "instance_id" {
  description = "The ID of the EC2 instance"
  value       = aws_instance.cw_agent_ec2.id
}

output "public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = aws_instance.cw_agent_ec2.public_ip
}

output "ssh_command" {
  description = "SSH command to connect to the instance (if key pair was provided)"
  value       = var.key_name != "" ? "ssh -i \"/path/to/${var.key_name}.pem\" ec2-user@${aws_instance.cw_agent_ec2.public_ip}" : "No key pair provided. Please use AWS SSM Session Manager or EC2 Instance Connect to connect."
}

output "aws_console_connect_url" {
  description = "AWS EC2 Console URL to easily connect to your instance"
  value       = "https://${var.aws_region}.console.aws.amazon.com/ec2/home?region=${var.aws_region}#InstanceDetails:instanceId=${aws_instance.cw_agent_ec2.id}"
}

output "cloudwatch_metrics_url" {
  description = "AWS CloudWatch Metrics Console URL to verify the agent metrics"
  value       = "https://${var.aws_region}.console.aws.amazon.com/cloudwatch/home?region=${var.aws_region}#metricsV2:graph=~();search=~'CWAgent"
}
