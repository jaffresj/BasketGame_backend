module.exports = (sequelize, DataTypes) => {
  const PlayerPosition = sequelize.define('player_positions', {
    player_id: {
      type: DataTypes.INTEGER.UNSIGNED,
      allowNull: false,
      primaryKey: true
    },
    position: {
      type: DataTypes.STRING(2),
      allowNull: false,
      primaryKey: true
    }
  }, {
    tableName: 'player_positions',
    timestamps: false
  });

  return PlayerPosition;
};
