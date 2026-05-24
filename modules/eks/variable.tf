variable "project_name" {
    type = string
}

variable "environment" {
  type = string
}

variable "cluster_name" {
    type = string
}

variable "kubernetes_version" {
    type = string
    default = "1.29"
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "common_tags" {
    type = map(string)
}