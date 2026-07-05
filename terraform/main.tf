# feast-feature-store
# Online/offline feature store with Redis
#
# INFRASTRUCTURE REQUIREMENTS
# Kubernetes 1 x 2vCPU / 4GB
# CPU: 200m / 1000m, MEM: 256Mi / 1Gi
# - Model registry: 5GB PVC (MinIO / S3)
# - Feature store: Redis 256MB
# Dependencies: - MLflow tracking server
# - MinIO / S3 compatible storage
# - Prometheus
# - Grafana
# Cost: **$0/month** Oracle Always Free (24GB RAM fits)
# GPU optional: $0.35/hr on RunPod

resource "kubernetes_namespace" "app" {
  metadata {
    name = var.namespace
    labels = { "app" = "feast-feature-store", "managed-by" = "terraform" }
  }
}

resource "kubernetes_deployment" "app" {
  metadata {
    name = "feast-feature-store"
    namespace = kubernetes_namespace.app.metadata[0].name
  }
  spec {
    replicas = var.replicas
    selector { match_labels = { app = "feast-feature-store" } }
    template {
      metadata { labels = { app = "feast-feature-store" } }
      spec {
        container {
          image = var.image
          name  = "app"
          port { container_port = 8080 }
          resources {
            requests = { cpu = "200m", memory = "256Mi" }
            limits   = { cpu = "1000m", memory = "1Gi" }
          }
          liveness_probe {
            http_get { path = "/healthz" port = 8080 }
            initial_delay_seconds = 5
          }
          readiness_probe {
            http_get { path = "/readyz" port = 8080 }
            initial_delay_seconds = 3
          }
          security_context {
            run_as_non_root = true
            run_as_user = 10001
            allow_privilege_escalation = false
            read_only_root_filesystem = true
          }
        }
        security_context { fs_group = 10001 }
      }
    }
  }
}

resource "kubernetes_service" "app" {
  metadata {
    name = "feast-feature-store"
    namespace = kubernetes_namespace.app.metadata[0].name
  }
  spec {
    selector = { app = "feast-feature-store" }
    port {
      port = 80
      target_port = 8080
    }
    type = "ClusterIP"
  }
}

resource "kubernetes_horizontal_pod_autoscaler_v2" "app" {
  metadata {
    name = "feast-feature-store"
    namespace = kubernetes_namespace.app.metadata[0].name
  }
  spec {
    scale_target_ref {
      api_version = "apps/v1"
      kind = "Deployment"
      name = kubernetes_deployment.app.metadata[0].name
    }
    min_replicas = 2
    max_replicas = 10
    metric {
      type = "Resource"
      resource {
        name = "cpu"
        target {
          type = "AverageUtilization"
          average_utilization = 70
        }
      }
    }
  }
}
