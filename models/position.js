module.exports = (sequelize, DataTypes) => {
  const Position = sequelize.define('Position', {
    position: {
      type: DataTypes.STRING(2),
      primaryKey: true
    }
  }, {
    tableName: 'positions',
    timestamps: false
  });

  Position.associate = models => {
    Position.belongsToMany(models.Player, {
      through: 'player_positions',
      foreignKey: 'position',
      otherKey: 'player_id'
    });
  };

  return Position;
};
