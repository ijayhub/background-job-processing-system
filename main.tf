#sqs
resource "aws_sqs_queue" "name" {
  name = var.queue
}

#ecr
resource "aws_ecr_repository" "job_worker_repo" {
  name = var.ecr_repo_name

  image_scanning_configuration {
    scan_on_push = true
  }
}

#ecs cluster
resource "aws_ecs_cluster" "worker_cluster" {
  name = var.ecs_cluster_name
}

#ecs task definition
resource "aws_ecs_task_definition" "job_worker_task" {

  family                   = var.ecs_task_family
  requires_compatibilities = ["EC2"]
  network_mode             = "awsvpc"

  cpu    = var.task_cpu
  memory = var.task_memory

  container_definitions = jsonencode([
    {
      name      = var.container_name
      image     = var.container_image
      essential = true
    }
  ])
}
#ecs task
# resource "aws_ecs_task" "run_worker" {
#   cluster         = aws_ecs_cluster.job_worker_cluster.id
#   task_definition = aws_ecs_task_definition.job_worker_task.arn
#   launch_type     = "EC2"

#   network_configuration {
#     subnets = data.aws_subnets.default.ids
#   }
# }