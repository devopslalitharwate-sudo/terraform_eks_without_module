resource "aws_eks_cluster" "eks_cluster" {
  name = "Private_EKS_Cluster"

  access_config {
    authentication_mode = "API"
  }

  role_arn = aws_iam_role.eks_master_role.arn
  version  = "1.31"

  vpc_config {
    subnet_ids = aws_subnet.private-subnet.*.id
    endpoint_private_access = true
    endpoint_public_access = true
	security_group_ids = [aws_security_group.eks_sg.id]
  }

  kubernetes_network_config {
  	service_ipv4_cidr = "172.20.0.0/16"
  }

  depends_on = [
      aws_iam_role_policy_attachment.eks-AmazonEKSClusterPolicy,
      aws_iam_role_policy_attachment.eks-AmazonEKSVPCResourceController,
    ]
}

