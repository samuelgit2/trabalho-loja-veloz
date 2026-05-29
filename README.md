Markdown
# 🌐 Loja Veloz - Arquitetura de Microsserviços e DevOps

Este repositório contém a especificação arquitetural e a implementação da malha de microsserviços para a plataforma de e-commerce **Loja Veloz**. O projeto foi desenhado focando em alta disponibilidade, resiliência, escalabilidade elástica e automação de infraestrutura (*Cloud-Native*).

---
## Video Pitch
Link: https://www.youtube.com/watch?v=z2RKnmqxw0w
---
## 🎯 Objetivo

O objetivo do projeto é propor uma solução escalável, modular e preparada para ambientes cloud-native utilizando:
* microsserviços;
* conteinerização;
* orquestração;
* infraestrutura como código (IaC);
* CI/CD;
* automação de deploy.

---

## 🏗️ Arquitetura do Sistema

A aplicação foi decomposta em serviços especialistas baseados no princípio de responsabilidade única, utilizando **Go** como linguagem core devido à sua alta performance e baixo consumo de memória:

* **API Gateway (Porta 3000):** Ponto único de entrada, responsável pelo roteamento e segurança das requisições.
* **Serviço de Pedidos (Porta 3001):** Core do negócio, responsável pela criação e gerenciamento do fluxo de compras.
* **Serviço de Estoque (Porta 3002):** Controle de inventário físico e atualização de produtos em tempo real.
* **Serviço de Pagamentos (Porta 3003):** Integração com gateways financeiros para validação de transações (Pix/Cartão).

---

## 🛠️ Tecnologias e Práticas DevOps Utilizadas

* **Linguagem:** Go (Golang) para construção de binários nativos de alta performance.
* **Containerização (Docker):** Uso de *Multi-Stage Builds* e imagens bases `distroless` do Google para máxima segurança (ambiente sem shell e rodando como usuário não-root).
* **Orquestração (Kubernetes):** Configuração de alta disponibilidade com *Self-Healing* (Liveness e Readiness Probes) e escalabilidade automática via HPA (Horizontal Pod Autoscaler).
* **Infraestrutura como Código (Terraform):** Provisionamento automatizado e replicável de toda a infraestrutura de rede e computação em nuvem.
* **CI/CD (GitHub Actions):** Pipeline automatizada para automação de testes, build de imagens de contêineres e estratégia de deployment automatizada.

---

## 🔹 Microsserviços

* API Gateway (Porta 3000): Ponto único de entrada, responsável pelo roteamento inteligente e segurança das requisições.
* Serviço de Pedidos (Porta 3001): Core do negócio, responsável pela criação e gerenciamento do fluxo de compras.
* Serviço de Estoque (Porta 3002): Controle de inventário físico e atualização de produtos em tempo real.
* Serviço de Pagamentos (Porta 3003): Integração financeira e validação das transações do e-commerce (Pix/Cartão).

---

## 🛠️ Tecnologias e Práticas DevOps Utilizadas

* Linguagem: Go (Golang) para construção de binários nativos de alta performance.
* Containerização (Docker): Uso de Multi-Stage Builds e imagens bases distroless do Google para máxima segurança (ambiente sem shell e rodando como usuário não-root).
* Orquestração (Kubernetes): Configuração de alta disponibilidade com Self-Healing (Liveness e Readiness Probes) e escalabilidade automática via HPA (Horizontal Pod Autoscaler).
* Infraestrutura como Código (Terraform): Provisionamento automatizado e replicável de toda a infraestrutura de rede e computação em nuvem.
* CI/CD (GitHub Actions): Pipeline automatizada para automação de testes, build de imagens de contêineres e estratégia de deployment automatizada.

---
## 📂 Estrutura do Repositório

```text
├── .github/workflows/    # Pipelines automatizadas de CI/CD
├── k8s/                  # Manifestos de Deployment e Services do Kubernetes
├── terraform/            # Scripts de automação de infraestrutura (main.tf)
└── services/             # Código-fonte de cada microsserviço especialista
    ├── api-gateway/
    ├── estoque-service/
    ├── pagamentos-service/
    └── pedidos-service/
```
## 🐳 Docker Compose

O Docker Compose foi planejado para definir, isolar e organizar as dependências e infraestrutura local dos serviços da aplicação de forma padronizada.
* padronização de ambiente;
* simplificação do setup local;
* facilidade de execução multiplataforma;
* redução de inconsistências entre dev e produção.

---

## ☸️ Kubernetes

A infraestrutura de produção no Kubernetes foi modelada utilizando manifests declarativos focando em alta resiliência.

📋 Recursos Utilizados
- Deployments e Services (LoadBalancer e ClusterIP);
- ConfigMaps e Secrets;

📈 Escalabilidade e Resiliência
- O projeto utiliza Horizontal Pod Autoscaler (HPA) para escalabilidade automática baseada na utilização de recursos computacionais.
- Estratégia adotada: escalabilidade horizontal elástica (escala de 3 para até 10 pods baseado em uso de CPU);
- Tolerância a falhas: Mecanismo de Self-Healing configurado via sondas de saúde Liveness e Readiness Probes.

Estratégia de Deploy
- Canary Deployment
- Estratégia utilizada no pipeline para mitigar riscos de atualizações, direcionando gradualmente o tráfego de produção para o novo ambiente.

Benefícios
- menor downtime geral;
- atualização controlada (apenas 5% de tráfego inicial para validação);
- capacidade de rollback instantâneo automatizado em caso de anomalias.

---

## ⚙️ CI/CD

Pipeline de automação de esteira desenvolvida utilizando GitHub Actions.
* automação de build multi-stage;
* validação de segurança estática de imagens contêiner;
* integração contínua sem falhas humanas;
* publicação automatizada em repositórios de imagens seguros.

---
 
💻 Execução Local

Como os microsserviços foram construídos de forma nativa e super leve em Go, a inicialização local dos servidores ocorre diretamente através do compilador executando os seguintes comandos em terminais ou abas separadas do VS Code:

* cd services/api-gateway
* go run main.go


* cd services/pedidos-service
* go run main.go


* cd services/estoque-service
* go run main.go

* cd services/pagamentos-service
* go run main.go
    

## 💡 Conceitos DevOps Aplicados

- Microsserviços;
- Conteinerização (Imagens Multi-stage e bases Distroless);
- Infraestrutura declarativa (Kubernetes);
- Infraestrutura como Código (Terraform);
- Escalabilidade horizontal elástica;
- Automação de deploy e resiliência;
- Integração contínua (CI/CD);
- Arquitetura cloud-native.
