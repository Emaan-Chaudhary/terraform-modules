resource "aws_s3_bucket" "remote-s3" {
  bucket = "${var.env}-${var.bucket_name}-32"

  tags = {
    Name        = "${var.env}-${var.bucket_name}-32"
    Environment = var.env
  }
}