module.exports = (sequelize, DataTypes) => {
  const Team = sequelize.define('Team', {
    id: {
      type: DataTypes.INTEGER.UNSIGNED,
      autoIncrement: true,
      primaryKey: true
    },
    name: {
      type: DataTypes.STRING(60),
      allowNull: false,
      unique: true
    },
    logo_patch: {
      type: DataTypes.STRING(255),
      allowNull: false,
      unique: true
    },
    budget: {
      type: DataTypes.DOUBLE,
      allowNull: false
    }
  }, {
    tableName: 'teams',
    timestamps: false
  });

  Team.associate = models => {
    Team.hasMany(models.Player, { foreignKey: 'teams_id' });
  };

  return Team;
};
