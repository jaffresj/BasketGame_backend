import express from 'express';
import cors from 'cors';
import helmet from 'helmet';
import dotenv from 'dotenv';
import morgan from 'morgan';

import { sequelize, Position } from './models/index.js';
import initPositions from './utils/initPositions.js';

dotenv.config();
const app = express();
const PORT = process.env.PORT || 3000;

app.use(helmet());
app.use(cors());
app.use(express.json());
app.use(morgan('dev'));

// Import routes
import playerRoutes from './routes/playerRoutes.js';

// Use routes
app.use('/api/players', playerRoutes);

// Init app
const startServer = async () => {
  try {
    await sequelize.authenticate();

    await sequelize.sync(); 
    await initPositions(Position); 

    app.listen(PORT, () => {
      console.log(`🚀 Serveur lancé sur http://localhost:${PORT}`);
    });
  } catch (err) {
    console.error('❌ Erreur lors du démarrage du serveur :', err);
  }
};

startServer();
