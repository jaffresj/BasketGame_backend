module.exports = (sequelize, DataTypes) => {
  const Player = sequelize.define('Player', {
    id: {
      type: DataTypes.INTEGER.UNSIGNED,
      autoIncrement: true,
      primaryKey: true
    },
    teams_id: {
      type: DataTypes.INTEGER.UNSIGNED,
      allowNull: true
    },
    first_name: {
      type: DataTypes.STRING(60),
      allowNull: false
    },
    last_name: {
      type: DataTypes.STRING(65),
      allowNull: false
    },
    height: {
      type: DataTypes.INTEGER,
      allowNull: false
    },
    weight: {
      type: DataTypes.INTEGER,
      allowNull: false
    },
    age: {
      type: DataTypes.INTEGER,
      allowNull: false
    },
    nationality: {
      type: DataTypes.STRING(45),
      allowNull: false
    }
  }, {
    tableName: 'players',
    timestamps: false
  });

  Player.associate = models => {
    Player.belongsTo(models.Team, { foreignKey: 'teams_id' });
    Player.hasOne(models.PlayerSkill, { foreignKey: 'players_id' });
    Player.belongsToMany(models.Position, {
      through: 'player_positions',
      foreignKey: 'player_id',
      otherKey: 'position'
    });
  };

  return Player;
};
