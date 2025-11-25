const express = require('express');
const app = express();
const PORT = 3000;

// Route principale
app.get('/', (req, res) => {
  res.send('Hello World! Mon premier service');
});

// Route pour vérifier que le service fonctionne
app.get('/health', (req, res) => {
  res.json({ status: 'OK', message: 'Le service fonctionne bien!' });
});

// Démarrer le serveur
app.listen(PORT, () => {
  console.log(`Serveur démarré sur le port ${PORT}`);
});