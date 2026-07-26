output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "id" {
  description = "The id (name) of the IAM user."
  value       = try(aws_iam_user.this[0].id, null)
}

output "arn" {
  description = "The ARN of the IAM user."
  value       = try(aws_iam_user.this[0].arn, null)
}

output "name" {
  description = "The name of the IAM user."
  value       = try(aws_iam_user.this[0].name, null)
}

output "unique_id" {
  description = "The unique id assigned by AWS to the IAM user."
  value       = try(aws_iam_user.this[0].unique_id, null)
}
