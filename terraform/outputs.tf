output "notification_email_queue_url" {
  value = aws_sqs_queue.notification_email_queue.id
}

output "notification_queue_arn" {
  value = aws_sqs_queue.notification_email_queue.arn
}