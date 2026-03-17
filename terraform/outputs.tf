output "namespace" {
  value = kubernetes_namespace.btech_namespace.metadata[0].name
}

output "deployment_name" {
  value = kubernetes_deployment.mongo_deploy.metadata[0].name
}
