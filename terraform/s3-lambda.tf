resource "aws_s3_bucket" "assets" {
  bucket = "bedrock-assets-alt-soe-025-0284"
  tags   = { Project = "barakat-2025-capstone" }
}

resource "aws_s3_bucket_notification" "asset_trigger" {
  bucket = aws_s3_bucket.assets.id
  lambda_function {
    lambda_function_arn = aws_lambda_function.processor.arn
    events              = ["s3:ObjectCreated:*"]
  }
  depends_on = [aws_lambda_permission.allow_s3]
}

resource "aws_lambda_function" "processor" {
  function_name    = "bedrock-asset-processor"
  runtime          = "python3.11"
  handler          = "lambda_function.lambda_handler"
  role             = aws_iam_role.lambda_role.arn
  filename         = "lambda.zip"
  source_code_hash = filebase64sha256("lambda.zip")
  tags             = { Project = "barakat-2025-capstone" }
}

resource "aws_lambda_permission" "allow_s3" {
  statement_id  = "AllowS3Invoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.processor.function_name
  principal     = "s3.amazonaws.com"
  source_arn    = aws_s3_bucket.assets.arn
}
