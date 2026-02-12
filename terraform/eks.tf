resource "aws_eks_cluster" "bedrock" {
  name     = "project-bedrock-cluster"
  version  = "1.34"
  role_arn = aws_iam_role.eks_cluster_role.arn

  vpc_config {
    subnet_ids = concat(
      aws_subnet.public[*].id,
      aws_subnet.private[*].id
    )
  }

  enabled_cluster_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ]

  lifecycle {
    ignore_changes = [
      compute_config,
      storage_config,
      kubernetes_network_config
    ]
  }

  tags = { Project = "barakat-2025-capstone" }
}

resource "aws_eks_node_group" "nodes" {
  cluster_name    = aws_eks_cluster.bedrock.name
  node_group_name = "project-bedrock-nodes"
  node_role_arn   = aws_iam_role.eks_node_role.arn
  subnet_ids      = aws_subnet.private[*].id

  scaling_config {
    desired_size = 3
    max_size     = 4
    min_size     = 2
  }

  capacity_type  = "SPOT"
  instance_types = ["t3.small"]

  tags = { Project = "barakat-2025-capstone" }
}
