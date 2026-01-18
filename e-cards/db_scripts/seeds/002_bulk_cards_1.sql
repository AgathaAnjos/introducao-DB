INSERT INTO tbl_cards (hp, name, info, attack, damage, weak, resis, retreat,
    cardNumberInCollection, collection_id, type_id, stage_id)
VALUES
(40, 'Bulbasaur', 'Seed Pokémon', 'Leech Seed', '20', 'Fire', NULL, '1', 44, 1, 1, 1),
(50, 'Ivysaur', 'Seed Pokémon', 'Vine Whip', '30', 'Fire', NULL, '2', 45, 1, 1, 2),
(80, 'Venusaur', 'Seed Pokémon', 'Solarbeam', '60', 'Fire', NULL, '3', 15, 1, 1, 3),
(60, 'Charmander', 'Lizard Pokémon', 'Ember', '30', 'Water', NULL, '1', 46, 1, 2, 1),
(80, 'Charmeleon', 'Flame Pokémon', 'Flamethrower', '50', 'Water', NULL, '2', 24, 1, 2, 2),
(120, 'Charizard', 'Flame Pokémon', 'Fire Spin', '100', 'Water', 'Fighting', '3', 4, 1, 2, 3),
(50, 'Squirtle', 'Tiny Turtle Pokémon', 'Bubble', '20', 'Lightning', NULL, '1', 7, 1, 3, 1),
(70, 'Wartortle', 'Turtle Pokémon', 'Withdraw', '30', 'Lightning', NULL, '1', 42, 1, 3, 2),
(40, 'Pikachu', 'Mouse Pokémon', 'Thunder Jolt', '30', 'Fighting', 'Metal', '1', 58, 1, 4, 1),

(70, 'Scyther', 'Mantis Pokémon', 'Slash', '30', 'Fire', NULL, '1', 10, 2, 1, 1),
(90, 'Kangaskhan', 'Parent Pokémon', 'Comet Punch', '20x', 'Fighting', NULL, '3', 5, 2, 11, 1),
(60, 'Jigglypuff', 'Balloon Pokémon', 'Lullaby', '—', 'Psychic', NULL, '1', 54, 2, 11, 1),
(80, 'Wigglytuff', 'Balloon Pokémon', 'Do the Wave', '10+', 'Psychic', NULL, '2', 32, 2, 11, 2),
(100, 'Snorlax', 'Sleeping Pokémon', 'Body Slam', '30', 'Fighting', NULL, '4', 11, 2, 11, 1),

(80, 'Gengar', 'Shadow Pokémon', 'Dark Mind', '30', 'Darkness', 'Fighting', '1', 5, 3, 5, 3),
(60, 'Gastly', 'Gas Pokémon', 'Lick', '10', 'Psychic', NULL, '1', 33, 3, 5, 1),
(70, 'Haunter', 'Gas Pokémon', 'Nightmare', '10', 'Psychic', NULL, '1', 29, 3, 5, 2),
(90, 'Aerodactyl', 'Fossil Pokémon', 'Wing Attack', '30', 'Lightning', NULL, '2', 1, 3, 6, 1),
(100, 'Kabutops', 'Shellfish Pokémon', 'Slash', '30', 'Grass', NULL, '2', 24, 3, 6, 2);
