# EKS Cluster
resource "aws_eks_cluster" "private_cluster" {
  name     = "private-eks"
  role_arn = aws_iam_role.eks_cluster_role.arn

  vpc_config {
    subnet_ids              = [
      aws_subnet.private_a.id,
      aws_subnet.private_b.id
    ]
    endpoint_public_access  = false
    endpoint_private_access = true
  }

  tags = {
    Name = "private-eks-cluster"
  }
}

# EKS Node Group
resource "aws_eks_node_group" "private_nodes" {
  cluster_name    = aws_eks_cluster.private_cluster.name
  node_group_name = "private-nodes"
  node_role_arn   = aws_iam_role.eks_node_role.arn
  subnet_ids      = [
    aws_subnet.private_a.id,
    aws_subnet.private_b.id
  ]
  instance_types = ["t3.micro"]
  scaling_config {
    desired_size = 2
    min_size     = 2
    max_size     = 4
  }

  tags = {
    Name = "private-eks-nodes"
  }
}
