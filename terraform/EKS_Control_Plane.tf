# EKS_IAM.tf
# Creates IAM roles and permissions for the cluster (CONTROL PLANE)
# This file does not create the EKS cluster itself.

# 1. EKS Cluster IAM Role
resource "aws_iam_role" "eks_cluster_role" {
  name = "${var.project_name}-eks-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "eks.amazonaws.com"
      }

      Action = "sts:AssumeRole"
    }]
  })

  tags = {
    Name = "${var.project_name}-eks-role"
  }
}

# 2. Attach permissions to the EKS Cluster Role
resource "aws_iam_role_policy_attachment" "eks_application_cluster_policy" {
  role       = aws_iam_role.eks_cluster_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

resource "aws_eks_cluster" "application" {
  name     = "${var.project_name}-application-cluster"
  role_arn = aws_iam_role.eks_cluster_role.arn
  version  = "1.34"

  vpc_config {
    subnet_ids = [
      aws_subnet.public_subnet_1.id,
      aws_subnet.public_subnet_2.id
    ]

    endpoint_private_access = true
    endpoint_public_access  = true
  }

  depends_on = [
    aws_iam_role_policy_attachment.eks_application_cluster_policy
  ]

  tags = {
    Name = "${var.project_name}-application-cluster"
  }
}

