module.exports = (sequelize, DataTypes) => {
  const PlayerSkill = sequelize.define('PlayerSkill', {
    players_id: {
      type: DataTypes.INTEGER.UNSIGNED,
      primaryKey: true
    },
    defense: {
      type: DataTypes.INTEGER,
      allowNull: false
    },
    strength: {
      type: DataTypes.INTEGER,
      allowNull: false
    },
    speed: {
      type: DataTypes.INTEGER,
      allowNull: false
    },
    dribble: {
      type: DataTypes.INTEGER,
      allowNull: false
    },
    pass: {
      type: DataTypes.INTEGER,
      allowNull: false
    },
    leg_game: {
      type: DataTypes.INTEGER,
      allowNull: false
    },
    '2pts': {
      type: DataTypes.INTEGER,
      allowNull: false,
      field: '2pts'
    },
    '3pts': {
      type: DataTypes.INTEGER,
      allowNull: false,
      field: '3pts'
    },
    jump_relaxation: {
      type: DataTypes.INTEGER,
      allowNull: false
    },
    qi: {
      type: DataTypes.INTEGER,
      allowNull: false
    },
    experience: {
      type: DataTypes.INTEGER,
      allowNull: true
    }
  }, {
    tableName: 'player_skills',
    timestamps: false
  });

  PlayerSkill.associate = models => {
    PlayerSkill.belongsTo(models.Player, { foreignKey: 'players_id' });
  };

  return PlayerSkill;
};
