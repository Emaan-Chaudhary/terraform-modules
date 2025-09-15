resource "aws_dynamodb_table" "basic-dynamodb-table" {
  name           = "${var.env}-emaan-infra-table"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = var.hash_key


  attribute {
    name = var.hash_key
    type = "S"
  }

   tags = {
    Name   = "${var.env}-emaan-infra-table"
    Environment = var.env
  }
}
