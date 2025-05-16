import { Player, PlayerSkill, Team, Position } from '../models/index.js';

export const getAllPlayers = async (req, res) => {
  try {
    const players = await Player.findAll({
      include: [
        { model: Team, attributes: ['name'] },
        { model: Position, attributes: ['position'], through: { attributes: [] } },
        { model: PlayerSkill }
      ]
    });
    res.status(200).json(players);
  } catch (error) {
    res.status(500).json({ error: 'Erreur serveur', details: error.message });
  }
};

export const getPlayerById = async (req, res) => {
  const { id } = req.params;
  try {
    const player = await Player.findByPk(id, {
      include: [
        { model: Position, attributes: ['position'], through: { attributes: [] } },
        Team,
        PlayerSkill
      ]
    });

    if (!player) return res.status(404).json({ error: 'Joueur introuvable' });

    res.status(200).json(player);
  } catch (error) {
    res.status(500).json({ error: 'Erreur serveur', details: error.message });
  }
};

export const createPlayer = async (req, res) => {
  try {
    const {
      first_name,
      last_name,
      height,
      weight,
      age,
      nationality,
      positions,
      skills
    } = req.body;

    const player = await Player.create({
      first_name,
      last_name,
      height,
      weight,
      age,
      nationality
    });

    await PlayerSkill.create({
      players_id: player.id,
      ...skills
    });

    if (positions && Array.isArray(positions)) {
      const posRecords = await Position.findAll({ where: { position: positions } });
      await player.addPositions(posRecords);
    }

    res.status(201).json({ message: 'Joueur créé avec succès', playerId: player.id });
  } catch (error) {
    res.status(500).json({ error: 'Erreur lors de la création', details: error.message });
  }
};

export const updatePlayer = async (req, res) => {
  const { id } = req.params;
  const {
    first_name,
    last_name,
    height,
    weight,
    age,
    nationality,
    positions,
    skills
  } = req.body;

  try {
    const player = await Player.findByPk(id);
    if (!player) return res.status(404).json({ error: 'Joueur introuvable' });

    await player.update({ first_name, last_name, height, weight, age, nationality });

    if (skills) {
      const playerSkill = await PlayerSkill.findOne({ where: { players_id: id } });
      if (playerSkill) {
        await playerSkill.update(skills);
      } else {
        await PlayerSkill.create({ players_id: id, ...skills });
      }
    }

    if (positions && Array.isArray(positions)) {
      const posRecords = await Position.findAll({ where: { position: positions } });
      await player.setPositions(posRecords);
    }

    res.status(200).json({ message: 'Joueur mis à jour avec succès' });
  } catch (error) {
    res.status(500).json({ error: 'Erreur lors de la mise à jour', details: error.message });
  }
};

export const deletePlayer = async (req, res) => {
  const { id } = req.params;

  try {
    const player = await Player.findByPk(id);
    if (!player) return res.status(404).json({ error: 'Joueur introuvable' });

    await PlayerSkill.destroy({ where: { players_id: id } });
    await player.setPositions([]);
    await player.destroy();

    res.status(200).json({ message: 'Joueur supprimé avec succès' });
  } catch (error) {
    res.status(500).json({ error: 'Erreur lors de la suppression', details: error.message });
  }
};
