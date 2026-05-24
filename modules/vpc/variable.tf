variable "project_name"{
    description = "Project name"
    type = string
}

variable "environment" {
    description = "environment name"
    type = string
}

variable "cluster_name" {
    description = "EKS cluster name"
    type =string
}

variable "vpc_cidr" {
    description = "CIDR block for VPC"
    type =string
}

variable "common_tags" {
    description = "Common tags"
    type = map(string)
}