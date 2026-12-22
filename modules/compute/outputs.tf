output "instance_id" {
  value = aws_instance.web.id
}

output "elastic_ip" {
  value = aws_eip.web.public_ip
}

output "security_group_id" {
  value = aws_security_group.web.id
}

output "instance_profile" {
  value = aws_iam_instance_profile.ec2.name
}
