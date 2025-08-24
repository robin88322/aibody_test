resource "aws_iam_role" "s3_readonly" {
  name = "S3ReadOnlyRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect    = "Allow",
      Principal = { Service = "ec2.amazonaws.com" },
      Action    = "sts:AssumeRole"
    }]
  })
}


resource "aws_iam_role_policy_attachment" "s3_attach" {
  role       = aws_iam_role.s3_readonly.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}


resource "aws_iam_instance_profile" "s3_profile" {
  name = "s3-readonly-profile"
  role = aws_iam_role.s3_readonly.name
}
