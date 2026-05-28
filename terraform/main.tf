# ---------------------------------------------------------------------------
# CONFIGURAÇÃO DO PROVIDER (Conector com a Nuvem)
# ---------------------------------------------------------------------------
terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = "loja-veloz-producao"
  region  = "us-central1"
}

# ---------------------------------------------------------------------------
# DEFINIÇÃO DA REDE DA INFRAESTRUTURA (VPC)
# ---------------------------------------------------------------------------
resource "google_compute_network" "vpc_network" {
  name                    = "loja-veloz-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "vpc_subnet" {
  name          = "loja-veloz-subnet-k8s"
  ip_cidr_range = "10.0.0.0/24"
  region        = "us-central1"
  network       = google_compute_network.vpc_network.id
}

# ---------------------------------------------------------------------------
# CRIAÇÃO DO CLUSTER KUBERNETES (GKE) PARA A LOJA VELOZ
# ---------------------------------------------------------------------------
resource "google_container_cluster" "k8s_cluster" {
  name     = "loja-veloz-kubernetes-cluster"
  location = "us-central1-a"

  # Associando o cluster à nossa rede isolada por segurança
  network    = google_compute_network.vpc_network.name
  subnetwork = google_compute_subnetwork.vpc_subnet.name

  # Habilitando o balanceamento de carga nativo
  ip_allocation_policy {}

  # Criando um Node Pool minimalista para produção (Mínimo 3 máquinas)
  initial_node_count = 3

  node_config {
    machine_type = "e2-standard-2" # 2 vCPUs, 8GB RAM (Ideal para microsserviços)
    
    # Boas práticas de segurança: Escopo mínimo de permissões para as máquinas
    oauth_scopes = [
      "https://www.googleapis.com/auth/logging.write",
      "https://www.googleapis.com/auth/monitoring",
      "https://www.googleapis.com/auth/devstorage.read_only" # Para puxar imagens do Registry
    ]

    labels = {
      ambiente = "producao"
    }
  }
}