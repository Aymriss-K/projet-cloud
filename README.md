# Projet Kubernetes - Cloud Computing

Projet réalisé dans le cadre du cours de Cloud Computing.

## 📋 Description

Application web Node.js déployée sur Kubernetes avec Docker.

## 🚀 Technologies utilisées

- **Node.js + Express** : Serveur web
- **Docker** : Containerisation
- **Kubernetes** : Orchestration de conteneurs
- **Minikube** : Cluster Kubernetes local

## 📦 Structure du projet
```
.
├── server.js           # Application Node.js
├── package.json        # Dépendances
├── Dockerfile          # Image Docker
├── deployment.yaml     # Deployment Kubernetes
└── service.yaml        # Service Kubernetes
```

## 🛠️ Installation et lancement

### Prérequis

- Node.js installé
- Docker Desktop installé
- Minikube installé
- kubectl installé

### Étape 1 : Cloner le projet
```bash
git clone projet-cloud
cd mon-projet-kubernetes
```

### Étape 2 : Installer les dépendances
```bash
npm install
```

### Étape 3 : Tester l'application localement
```bash
node server.js
```

Puis ouvrir http://localhost:3000

### Étape 4 : Build et push de l'image Docker

**Important** : Remplacez `VOTRE_USERNAME` par votre nom d'utilisateur Docker Hub
```bash
docker build -t VOTRE_USERNAME/mon-app-node:v1 .
docker push VOTRE_USERNAME/mon-app-node:v1
```

### Étape 5 : Déployer sur Kubernetes
```bash
# Démarrer Minikube
minikube start

# Appliquer les configurations
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

# Obtenir l'URL
minikube service mon-app-service --url
```

## 🧪 Vérifier le déploiement
```bash
# Voir les pods
kubectl get pods

# Voir les services
kubectl get services

# Voir tous les déploiements
kubectl get deployments
```

## 👥 Auteurs

- Aymar KINGOUM TAKA
- Ryan PENTE PENTE

## 📅 Date

25 NOVEMBRE 2025
