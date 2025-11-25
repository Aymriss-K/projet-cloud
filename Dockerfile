# Étape 1 : Partir d'une image de base qui contient Node.js
FROM node:18-alpine

# Étape 2 : Définir le répertoire de travail dans le conteneur
WORKDIR /app

# Étape 3 : Copier les fichiers de dépendances
COPY package*.json ./

# Étape 4 : Installer les dépendances
RUN npm install

# Étape 5 : Copier tout le code de l'application
COPY . .

# Étape 6 : Exposer le port 3000
EXPOSE 3000

# Étape 7 : Commande pour démarrer l'application
CMD ["node", "server.js"]