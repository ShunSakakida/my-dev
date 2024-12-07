resource "aws_ami_from_instance" "main" {
  name               = "${var.prefix}-ami"
  source_instance_id = var.instance_id
  description        = "An AMI created from the EC2 instance"

  tags = {
    Name = "${var.prefix}-ami"
  }
}
