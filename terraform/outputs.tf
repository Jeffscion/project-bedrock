output "cluster_name" {
  value = aws_eks_cluster.bedrock.name
}

output "cluster_endpoint" {
  value = aws_eks_cluster.bedrock.endpoint
}

output "region" {
  value = "us-east-1"
}

output "vpc_id" {
  value = aws_vpc.bedrock.id
}

output "assets_bucket_name" {
  value = aws_s3_bucket.assets.bucket
}

output "bedrock_dev_access_key" {
  value     = aws_iam_access_key.dev_key.id
  sensitive = true
}

output "bedrock_dev_secret_key" {
  value     = aws_iam_access_key.dev_key.secret
  sensitive = true
}
