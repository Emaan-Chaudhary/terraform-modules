# dev environment
module "dev-infra"{
    source = "./infra-app"
    env = "dev"
    ec2_ami_id = "ami-0cfde0ea8edd312d4" # ubuntu 20.04 in us-east-1
    instance_type = "t3.micro"
    instance_count = 1
    hash_key = "studentID"
    bucket_name = "bucket"
}

# prod environment
module "prod-infra"{
    source = "./infra-app"
    env = "prod"
    ec2_ami_id = "ami-0cfde0ea8edd312d4" # ubuntu 20.04 in us-east-1
    instance_type = "t3.small"
    instance_count = 2
    hash_key = "studentID"
    bucket_name = "bucket"
}
# dev environment
module "stagging-infra"{
    source = "./infra-app"
    env = "stg"
    ec2_ami_id = "ami-0cfde0ea8edd312d4" # ubuntu 20.04 in us-east-1
    instance_type = "t3.micro"
    instance_count = 1
    hash_key = "studentID"
    bucket_name = "bucket"
}