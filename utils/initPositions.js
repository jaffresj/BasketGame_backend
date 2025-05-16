async function initPositions(Position) {
  const defaultPositions = ['C', 'PF', 'PG', 'SF', 'SG'];

  const count = await Position.count();
  if (count === 0) {
    await Promise.all(
      defaultPositions.map(pos =>
        Position.create({ position: pos })
      )
    );
    console.log('✅ Postes ajoutés dans la table positions');
  } else {
    console.log('ℹ️ la table positions contient déjà des données');
  }
}

module.exports = initPositions;
