resource "aws_lambda_function" "notification_lambda" {

  function_name = "notification-service"

  role = aws_iam_role.lambda_role.arn

  handler = "handlers/sendNotifications.handler"

  runtime = "nodejs18.x"

  filename         = "${path.module}/zips/sendNotifications.zip"
  source_code_hash = filebase64sha256("${path.module}/zips/sendNotifications.zip")

  environment {

    variables = {

      NOTIFICATION_TABLE        = aws_dynamodb_table.notification_table.name
      NOTIFICATION_ERROR_TABLE  = aws_dynamodb_table.notification_error_table.name
      TEMPLATE_BUCKET           = aws_s3_bucket.templates_bucket.bucket
      EMAIL_FROM      = "mfna24brayan@gmail.com"
    }

  }

}

resource "aws_lambda_event_source_mapping" "notification_email_trigger" {

  event_source_arn = aws_sqs_queue.notification_email_queue.arn

  function_name = aws_lambda_function.notification_lambda.arn

  batch_size = 10

}