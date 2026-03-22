terraform {
    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "~> 3.0"
        }
    }
}

provider "aws" {
    region = "ap-northeast-2"
}

# --- [S3 리소스: 2개] ---
resource "aws_s3_bucket" "S3Bucket" {
    bucket = "edge-cam-dashboard-2026"
}

resource "aws_s3_bucket" "S3Bucket2" {
    bucket = "edge-cam-hwangchany0ung-2026"
}

resource "aws_s3_bucket_policy" "S3BucketPolicy" {
    bucket = aws_s3_bucket.S3Bucket.id
    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [{
            Sid       = "PublicReadGetObject"
            Effect    = "Allow"
            Principal = "*"
            Action    = "s3:GetObject"
            Resource  = "${aws_s3_bucket.S3Bucket.arn}/*"
        }]
    })
}

resource "aws_s3_bucket_policy" "S3BucketPolicy2" {
    bucket = aws_s3_bucket.S3Bucket2.id
    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Effect    = "Allow"
                Principal = { Service = "delivery.logs.amazonaws.com" }
                Action    = "s3:PutObject"
                Resource  = "${aws_s3_bucket.S3Bucket2.arn}/AWSLogs/771004632699/*"
            },
            {
                Sid       = "PublicReadGetObject"
                Effect    = "Allow"
                Principal = "*"
                Action    = "s3:GetObject"
                Resource  = "${aws_s3_bucket.S3Bucket2.arn}/*"
            }
        ]
    })
}

# --- [네트워크 리소스: VPC, Subnet, IGW, Routing - 15개 내외] ---
resource "aws_vpc" "EC2VPC" {
    cidr_block           = "10.0.0.0/16"
    enable_dns_support   = true
    enable_dns_hostnames = true
    tags = { Name = "Project: Zero-Cost-Webcam" }
}

resource "aws_subnet" "EC2Subnet" {
    vpc_id            = aws_vpc.EC2VPC.id
    cidr_block        = "10.0.100.0/24"
    availability_zone = "ap-northeast-2a"
}

resource "aws_subnet" "EC2Subnet2" {
    vpc_id            = aws_vpc.EC2VPC.id
    cidr_block        = "10.0.1.0/24"
    availability_zone = "ap-northeast-2a"
    map_public_ip_on_launch = true
}

resource "aws_subnet" "EC2Subnet3" {
    vpc_id            = aws_vpc.EC2VPC.id
    cidr_block        = "10.0.10.0/24"
    availability_zone = "ap-northeast-2c"
}

resource "aws_subnet" "EC2Subnet4" {
    vpc_id            = aws_vpc.EC2VPC.id
    cidr_block        = "10.0.20.0/24"
    availability_zone = "ap-northeast-2c"
}

resource "aws_internet_gateway" "EC2InternetGateway" {
    vpc_id = aws_vpc.EC2VPC.id
    tags   = { Name = "MyIGW" }
}

resource "aws_route_table" "EC2RouteTable" {
    vpc_id = aws_vpc.EC2VPC.id
    tags   = { Name = "MyPublicRouting" }
}

resource "aws_route_table" "EC2RouteTable2" {
    vpc_id = aws_vpc.EC2VPC.id
    tags   = { Name = "MyPrivateRouting" }
}

resource "aws_route" "PublicRoute" {
    route_table_id         = aws_route_table.EC2RouteTable.id
    destination_cidr_block = "0.0.0.0/0"
    gateway_id             = aws_internet_gateway.EC2InternetGateway.id
}

resource "aws_vpc_endpoint" "S3Endpoint" {
    vpc_id            = aws_vpc.EC2VPC.id
    service_name      = "com.amazonaws.ap-northeast-2.s3"
    vpc_endpoint_type = "Gateway"
    route_table_ids   = [aws_route_table.EC2RouteTable2.id]
}

resource "aws_route_table_association" "Assoc1" {
    subnet_id      = aws_subnet.EC2Subnet2.id
    route_table_id = aws_route_table.EC2RouteTable.id
}

# --- [보안 그룹 리소스: 2개 - VPC ID 수정 완료] ---
resource "aws_security_group" "EC2SecurityGroup" {
    name        = "RDS-SG"
    vpc_id      = aws_vpc.EC2VPC.id
    ingress {
        from_port   = 3306
        to_port     = 3306
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"] # 실제 환경에 맞게 조정 가능
    }
    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

resource "aws_security_group" "EC2SecurityGroup2" {
    name        = "Lambda-SG"
    vpc_id      = aws_vpc.EC2VPC.id # [중요 수정] 기본 VPC ID 대신 커스텀 VPC ID 사용
    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

# --- [RDS 리소스: 3개] ---
resource "aws_db_subnet_group" "RDSDBSubnetGroup" {
    name       = "edge-cam-subnet-group"
    subnet_ids = [aws_subnet.EC2Subnet.id, aws_subnet.EC2Subnet2.id, aws_subnet.EC2Subnet3.id]
}

resource "aws_db_instance" "RDSDBInstance" {
    identifier             = "edge-security-db"
    allocated_storage      = 20
    instance_class         = "db.t3.micro"
    engine                 = "mysql"
    username               = "admin"
    password               = var.db_password
    db_name                = "security_logs"
    db_subnet_group_name   = aws_db_subnet_group.RDSDBSubnetGroup.name
    vpc_security_group_ids = [aws_security_group.EC2SecurityGroup.id]
    publicly_accessible    = true
    skip_final_snapshot    = true
}

# --- [Lambda 및 IAM 리소스: 10개 내외] ---
resource "aws_iam_role" "IAMRole" {
    name = "GraduationProject-Lambda-RDS-Role"
    assume_role_policy = jsonencode({
        Version = "2012-10-17"
        Statement = [{ Action = "sts:AssumeRole", Effect = "Allow", Principal = { Service = "lambda.amazonaws.com" } }]
    })
}

resource "aws_iam_role" "IAMRole3" {
    name = "ZeroCostWebcam-Lambda-Role"
    assume_role_policy = jsonencode({
        Version = "2012-10-17"
        Statement = [{ Action = "sts:AssumeRole", Effect = "Allow", Principal = { Service = "lambda.amazonaws.com" } }]
    })
}

resource "aws_lambda_layer_version" "LambdaLayerVersion" {
    layer_name          = "pymysql-layer"
    compatible_runtimes = ["python3.12"]
    s3_bucket           = "awslambda-ap-ne-2-layers"
    s3_key              = "pymysql-layer.zip" # 보관용 경로
}

resource "aws_lambda_function" "LambdaFunction" {
    function_name = "Graduation-Project-Read-DB"
    role          = aws_iam_role.IAMRole.arn
    handler       = "lambda_function.lambda_handler"
    runtime       = "python3.12"
    layers        = [aws_lambda_layer_version.LambdaLayerVersion.arn]
    vpc_config {
        subnet_ids         = [aws_subnet.EC2Subnet.id]
        security_group_ids = [aws_security_group.EC2SecurityGroup2.id]
    }
    environment {
        variables = {
            DB_HOST = aws_db_instance.RDSDBInstance.address
            DB_USER = "admin"
            DB_PASS = var.db_password
            DB_NAME = "security_logs"
        }
    }
}

resource "aws_lambda_function" "LambdaFunction2" {
    function_name = "S3ImageAnalyzer"
    role          = aws_iam_role.IAMRole3.arn
    handler       = "lambda_function.lambda_handler"
    runtime       = "python3.12"
    layers        = [aws_lambda_layer_version.LambdaLayerVersion.arn]
    vpc_config {
        subnet_ids         = [aws_subnet.EC2Subnet.id]
        security_group_ids = [aws_security_group.EC2SecurityGroup2.id]
    }
    environment {
        variables = {
            DB_HOST = aws_db_instance.RDSDBInstance.address
            DB_NAME = "security_logs"
        }
    }
}

# --- [API Gateway & Cognito: 15개 내외] ---
resource "aws_api_gateway_rest_api" "ApiGatewayRestApi" {
    name = "Graduation-Project-Read-DB-API"
}

resource "aws_api_gateway_resource" "ApiGatewayResource" {
    rest_api_id = aws_api_gateway_rest_api.ApiGatewayRestApi.id
    parent_id   = aws_api_gateway_rest_api.ApiGatewayRestApi.root_resource_id
    path_part   = "Graduation-Project-Read-DB"
}

resource "aws_api_gateway_method" "ApiGatewayMethod" {
    rest_api_id   = aws_api_gateway_rest_api.ApiGatewayRestApi.id
    resource_id   = aws_api_gateway_resource.ApiGatewayResource.id
    http_method   = "GET"
    authorization = "NONE"
}

resource "aws_cognito_user_pool" "CognitoUserPool" {
    name = "edge-cam-user-pool"
}

resource "aws_cognito_user_pool_client" "CognitoUserPoolClient" {
    name         = "edge-cam-user-pool-client"
    user_pool_id = aws_cognito_user_pool.CognitoUserPool.id
}

# --- [권한/연결 리소스: 4개] ---
resource "aws_lambda_permission" "LambdaPermission" {
    action        = "lambda:InvokeFunction"
    function_name = aws_lambda_function.LambdaFunction.function_name
    principal     = "apigateway.amazonaws.com"
}

resource "aws_lambda_permission" "LambdaPermission3" {
    action        = "lambda:InvokeFunction"
    function_name = aws_lambda_function.LambdaFunction2.function_name
    principal     = "s3.amazonaws.com"
    source_arn    = aws_s3_bucket.S3Bucket2.arn
}