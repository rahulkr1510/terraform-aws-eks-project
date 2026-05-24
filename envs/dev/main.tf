locals{
    common_tags={
        Project = var.project_name
        Environment = var.environment
        ManagedBy = "Terraform"
    }
}

module "vpc" {
    source = "../../modules/vpc"
    project_name = var.project_name
    environment = var.environment
    cluster_name = var.cluster_name
    vpc_cidr ="10.0.0.0/16"
    common_tags =local.common_tags
}

module "eks" {
    source = "../../modules/eks"
    cluster_name = var.cluster_name
    environment = var.environment
    project_name = var.project_name
    kubernetes_version = "1.30"
    private_subnet_ids = module.vpc.private_subnet_ids

     common_tags =local.common_tags

}
