variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "notification_queue_name" {
  type    = string
  default = "notification-queue"
}

variable "lambda_function_name" {
  type    = string
  default = "notification-service"
}

variable "project_name" {
    type = string
    default = "notification-service"
}