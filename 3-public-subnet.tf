resource "aws_subnet" "public-subnet" {
  vpc_id     = aws_vpc.eks_vpc.id
  cidr_block = "10.0.5.0/24"
  availability_zone = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true
  tags = {
    Name = "EKS Public Subnet"
    "kubernetes.io/cluster/Private_EKS_Cluster" = "shared"
    "kubernetes.io/role/elb" = "1"
  }
}
