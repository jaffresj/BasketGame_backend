const { Sequelize, DataTypes } = require('sequelize');
const sequelize = require('./db');

const Team = require('./team')(sequelize, DataTypes);
const Position = require('./position')(sequelize, DataTypes);
const Player = require('./player')(sequelize, DataTypes);
const PlayerSkill = require('./playerSkill')(sequelize, DataTypes);
const PlayerPosition = require('./playerPosition')(sequelize, DataTypes);

// Charger les associations
Team.associate?.({ Player });
Player.associate?.({ Team, PlayerSkill, Position });
Position.associate?.({ Player });

// Connecter la table pivot
Player.belongsToMany(Position, {
  through: PlayerPosition,
  foreignKey: 'player_id',
  otherKey: 'position'
});
Position.belongsToMany(Player, {
  through: PlayerPosition,
  foreignKey: 'position',
  otherKey: 'player_id'
});

module.exports = {
  sequelize,
  Sequelize,
  Team,
  Position,
  Player,
  PlayerSkill,
  PlayerPosition
};
