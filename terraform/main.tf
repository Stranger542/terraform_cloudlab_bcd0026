terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }
  }
}
provider "kubernetes" {
  config_path = "~/.kube/config"
}
# Task 1: Create a Namespace for your B.Tech projects
resource "kubernetes_namespace" "btech_namespace" {
  metadata {
    name = var.namespace_name
  }
}
# Task 1: Create a Deployment for a MongoDB service
resource "kubernetes_deployment" "mongo_deploy" {
  metadata {
    name      = "mongodb-deployment"
    namespace = kubernetes_namespace.btech_namespace.metadata[0].name
  }
  spec {
    replicas = 1
    selector {
      match_labels = {
        app = "mongodb"
      }
    }
    template {
      metadata {
        labels = {
          app = "mongodb"
        }
      }
      spec {
        container {
          image = "mongo:latest"
          name  = "mongodb"
          port {
            container_port = 27017
          }
        }
      }
    }
  }
}
