#defining the region where we want to deploy our resources
variable "region" {
  description = "The AWS region to deploy resources in"
  type        = string
}
#defining the name of the SQS queue where job processing will be handled
variable "queue" {
  description = "Name of the SQS queue"
  type        = string
}
#defining ecr
variable "ecr_repo_name" {
  description = "Name of the ECR repository"
  type        = string
}

#defining ecs cluster
variable "ecs_cluster_name" {
  description = "Name of the ECS cluster"
  type        = string
}

#creating task defination for our worker
variable "ecs_task_family" {
  description = "Name of the ECS task"
  type        = string
}

variable "container_name" {
  description = "Name of the container"
  type        = string
}

variable "container_image" {
  description = "ECR image for the worker"
  type        = string
}

variable "task_cpu" {
  description = "CPU for the ECS task"
  type        = string
}

variable "task_memory" {
  description = "Memory for the ECS task"
  type        = string
}
