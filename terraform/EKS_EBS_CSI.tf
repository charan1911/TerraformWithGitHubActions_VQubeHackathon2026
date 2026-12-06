resource "aws_iam_role_policy_attachment" "ebs_csi_policy" {
  role       = aws_iam_role.eks_node_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
}

//---------------------------------------------

resource "aws_eks_addon" "ebs_csi" {
  cluster_name = aws_eks_cluster.application.name
  addon_name   = "aws-ebs-csi-driver"

  depends_on = [
    aws_iam_role_policy_attachment.ebs_csi_policy
  ]
}