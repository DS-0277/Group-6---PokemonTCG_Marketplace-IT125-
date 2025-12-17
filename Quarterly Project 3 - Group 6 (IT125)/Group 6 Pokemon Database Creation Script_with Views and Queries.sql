-- Database Creation Script
-- Note: The exact syntax for creating a database can vary between SQL dialects (e.g., MySQL, PostgreSQL, SQL Server).
-- This is a common syntax.

CREATE DATABASE PokemonTCG_Marketplace;
USE PokemonTCG_Marketplace;
-- For PostgreSQL, you would use: \c PokemonTCG_Marketplace;

-- 1. Table: sets
CREATE TABLE sets (
    set_id INT PRIMARY KEY,
    set_name VARCHAR(255) NOT NULL,
    set_release_date DATE
);

-- 2. Table: rarity
CREATE TABLE rarity (
    rarity_id INT PRIMARY KEY,
    rarity VARCHAR(50) NOT NULL UNIQUE
);

-- 3. Table: illustrators
CREATE TABLE illustrators (
    illustrator_id INT PRIMARY KEY,
    illustrator_name VARCHAR(255) NOT NULL
);

-- 4. Table: energy_type
CREATE TABLE energy_type (
    energy_type_id INT PRIMARY KEY,
    energy_type VARCHAR(50) NOT NULL UNIQUE
);

-- 5. Table: users
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    user_name_first VARCHAR(100),
    user_name_last VARCHAR(100),
    user_email VARCHAR(255) UNIQUE,
    user_city VARCHAR(100),
    user_country VARCHAR(100)
);

-- 6. Table: listing_type
CREATE TABLE listing_type (
    listing_type_id INT PRIMARY KEY,
    listing_type VARCHAR(50) NOT NULL UNIQUE
);

-- 7. Table: status_types
CREATE TABLE status_types (
    status_type_id INT PRIMARY KEY,
    status_type VARCHAR(50) NOT NULL UNIQUE
);

-- 8. Table: pokemon_card
-- Depends on sets, illustrators, rarity
CREATE TABLE pokemon_card (
    card_id INT PRIMARY KEY,
    set_id INT NOT NULL,
    card_name VARCHAR(255) NOT NULL,
    health_point INT,
    weakness VARCHAR(50),
    resistance VARCHAR(50),
    evolution_stage VARCHAR(50),
    ability VARCHAR(255),
    move_one VARCHAR(255),
    move_two VARCHAR(255),
    retreat_cost INT,
    illustrator_id INT,
    rarity_id INT,
    FOREIGN KEY (set_id) REFERENCES sets(set_id),
    FOREIGN KEY (illustrator_id) REFERENCES illustrators(illustrator_id),
    FOREIGN KEY (rarity_id) REFERENCES rarity(rarity_id)
);

-- 9. Table: pokemon_card_energy_type
-- Junction table for Many-to-Many relationship between pokemon_card and energy_type
-- Depends on pokemon_card, energy_type
CREATE TABLE pokemon_card_energy_type (
    pokemon_card_energy_type_id INT PRIMARY KEY,
    card_id INT NOT NULL,
    energy_type_id INT NOT NULL,
    FOREIGN KEY (card_id) REFERENCES pokemon_card(card_id),
    FOREIGN KEY (energy_type_id) REFERENCES energy_type(energy_type_id)
);

-- 10. Table: listings
-- Depends on users, status_types, listing_type
CREATE TABLE listings (
    listing_id INT PRIMARY KEY,
    user_id INT NOT NULL, -- Seller/Lister
    buyer_id INT, -- Buyer (Nullable for active/pending/cancelled listings)
    price NUMERIC(10, 2), -- Final transaction price
    status_type_id INT NOT NULL,
    listing_type_id INT NOT NULL,
    listing_date DATETIME,
    updated_at DATETIME,
    closed_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (buyer_id) REFERENCES users(user_id),
    FOREIGN KEY (status_type_id) REFERENCES status_types(status_type_id),
    FOREIGN KEY (listing_type_id) REFERENCES listing_type(listing_type_id)
);

-- 11. Table: listing_item
-- Tracks individual cards within a listing
-- Depends on listings, pokemon_card
CREATE TABLE listing_item (
    listing_item_id INT PRIMARY KEY,
    listing_id INT NOT NULL,
    card_id INT NOT NULL,
    quantity INT NOT NULL,
    price_each NUMERIC(10, 2),
    FOREIGN KEY (listing_id) REFERENCES listings(listing_id),
    FOREIGN KEY (card_id) REFERENCES pokemon_card(card_id)
);


-- 12. Insert Sample Data

-- SQL INSERT Script for rarity.csv (Table: rarity)
INSERT INTO rarity (rarity_id, rarity)
VALUES
(1, 'Common'),
(2, 'Uncommon'),
(3, 'Rare'),
(4, 'Ultra Rare'),
(5, 'Secret Rare');

-- SQL INSERT Script for sets.csv (Table: sets)
INSERT INTO sets (set_id, set_name, set_release_date)
VALUES
(1, 'Base Set', '1999-01-09'),
(2, 'Jungle', '1999-06-16'),
(3, 'Fossil', '1999-10-10'),
(4, 'Team Rocket', '2000-04-24'),
(5, 'Neo Genesis', '2000-12-16'),
(6, 'Neo Discovery', '2001-06-01'),
(7, 'Neo Revelation', '2001-09-21'),
(8, 'Gym Heroes', '2000-08-14'),
(9, 'Gym Challenge', '2000-10-16'),
(10, 'Ruby & Sapphire', '2003-07-01'),
(11, 'Diamond & Pearl', '2007-05-23'),
(12, 'Black & White', '2011-04-25'),
(13, 'XY', '2014-02-05'),
(14, 'Sun & Moon', '2017-02-03'),
(15, 'Sword & Shield', '2020-02-07');

-- SQL INSERT Script for illustrators.csv (Table: illustrators)
INSERT INTO illustrators (illustrator_id, illustrator_name)
VALUES
(1, 'Ken Sugimori'),
(2, 'Mitsuhiro Arita'),
(3, 'Kagemaru Himeno'),
(4, 'Atsuko Nishida'),
(5, '5ban Graphics'),
(6, 'TOKIYA'),
(7, 'Sanosuke Sakuma'),
(8, 'Akira Komayama'),
(9, 'Eske Yoshinob'),
(10, 'Satoshi Shirai');

-- SQL INSERT Script for energy_type.csv (Table: energy_type)
INSERT INTO energy_type (energy_type_id, energy_type)
VALUES
(1, 'Grass'),
(2, 'Fire'),
(3, 'Water'),
(4, 'Lightning'),
(5, 'Psychic'),
(6, 'Fighting'),
(7, 'Darkness'),
(8, 'Metal'),
(9, 'Fairy'),
(10, 'Dragon'),
(11, 'Colorless');

-- SQL INSERT Script for users.csv (Table: users)
INSERT INTO users (user_id, user_name_first, user_name_last, user_email, user_city, user_country)
VALUES
(1, 'Liam', 'Nguyen', 'liam.nguyen@example.com', 'Seattle', 'USA'),
(2, 'Olivia', 'Patel', 'olivia.patel@example.com', 'Portland', 'USA'),
(3, 'Noah', 'Kim', 'noah.kim@example.com', 'San Jose', 'USA'),
(4, 'Emma', 'Garcia', 'emma.garcia@example.com', 'Los Angeles', 'USA'),
(5, 'Oliver', 'Hernandez', 'oliver.hernandez@example.com', 'Chicago', 'USA'),
(6, 'Ava', 'Rossi', 'ava.rossi@example.com', 'New York', 'USA'),
(7, 'Elijah', 'Smith', 'elijah.smith@example.com', 'Austin', 'USA'),
(8, 'Sophia', 'Khan', 'sophia.khan@example.com', 'Toronto', 'Canada'),
(9, 'James', 'Brown', 'james.brown@example.com', 'Vancouver', 'Canada'),
(10, 'Isabella', 'Johnson', 'isabella.johnson@example.com', 'London', 'UK'),
(11, 'Benjamin', 'Lee', 'benjamin.lee@example.com', 'Sydney', 'Australia'),
(12, 'Mia', 'Martinez', 'mia.martinez@example.com', 'Madrid', 'Spain'),
(13, 'Lucas', 'Anderson', 'lucas.anderson@example.com', 'Dublin', 'Ireland'),
(14, 'Charlotte', 'Wong', 'charlotte.wong@example.com', 'Hong Kong', 'China'),
(15, 'Mason', 'Baker', 'mason.baker@example.com', 'Auckland', 'New Zealand'),
(16, 'Amelia', 'Davis', 'amelia.davis@example.com', 'Denver', 'USA'),
(17, 'Ethan', 'Wilson', 'ethan.wilson@example.com', 'Phoenix', 'USA'),
(18, 'Harper', 'Moore', 'harper.moore@example.com', 'Dallas', 'USA'),
(19, 'Alexander', 'Taylor', 'alexander.taylor@example.com', 'Boston', 'USA'),
(20, 'Evelyn', 'Thomas', 'evelyn.thomas@example.com', 'San Diego', 'USA'),
(21, 'Henry', 'Martin', 'henry.martin@example.com', 'Atlanta', 'USA'),
(22, 'Abigail', 'Thompson', 'abigail.thompson@example.com', 'Miami', 'USA'),
(23, 'Jacob', 'White', 'jacob.white@example.com', 'Houston', 'USA'),
(24, 'Emily', 'Lopez', 'emily.lopez@example.com', 'Montreal', 'Canada'),
(25, 'Michael', 'Clark', 'michael.clark@example.com', 'Ottawa', 'Canada'),
(26, 'Elizabeth', 'Lewis', 'elizabeth.lewis@example.com', 'Birmingham', 'UK'),
(27, 'Daniel', 'Walker', 'daniel.walker@example.com', 'Manchester', 'UK'),
(28, 'Sofia', 'Hall', 'sofia.hall@example.com', 'Bristol', 'UK'),
(29, 'Logan', 'Allen', 'logan.allen@example.com', 'Perth', 'Australia'),
(30, 'Avery', 'Young', 'avery.young@example.com', 'Melbourne', 'Australia'),
(31, 'Jackson', 'King', 'jackson.king@example.com', 'Adelaide', 'Australia'),
(32, 'Ella', 'Scott', 'ella.scott@example.com', 'Zurich', 'Switzerland'),
(33, 'Jayden', 'Ramirez', 'jayden.ramirez@example.com', 'Geneva', 'Switzerland'),
(34, 'Grace', 'Green', 'grace.green@example.com', 'Stockholm', 'Sweden'),
(35, 'Caleb', 'Adams', 'caleb.adams@example.com', 'Oslo', 'Norway'),
(36, 'Chloe', 'Nelson', 'chloe.nelson@example.com', 'Copenhagen', 'Denmark'),
(37, 'Samuel', 'Carter', 'samuel.carter@example.com', 'Helsinki', 'Finland'),
(38, 'Zoe', 'Mitchell', 'zoe.mitchell@example.com', 'Warsaw', 'Poland'),
(39, 'Ryan', 'Perez', 'ryan.perez@example.com', 'Budapest', 'Hungary'),
(40, 'Lily', 'Roberts', 'lily.roberts@example.com', 'Prague', 'Czech Republic');

-- SQL INSERT Script for pokemon_card.csv (Table: pokemon_card)
INSERT INTO pokemon_card (card_id, set_id, card_name, health_point, weakness, resistance, evolution_stage, ability, move_one, move_two, retreat_cost, illustrator_id, rarity_id)
VALUES
(1, 1, 'Bulbasaur', 60, 'Fire', 'Water', 'Basic', 'Overgrow', 'Tackle', 'Vine Whip', 1, 1, 1),
(2, 2, 'Ivysaur', 80, 'Fire', 'Water', 'Stage 1', 'Chlorophyll', 'Razor Leaf', 'Seed Bomb', 2, 1, 2),
(3, 3, 'Venusaur', 150, 'Fire', 'Water', 'Stage 2', 'Thick Fat', 'Solar Beam', 'Giga Drain', 4, 2, 3),
(4, 4, 'Charmander', 50, 'Water', 'Grass', 'Basic', 'Blaze', 'Scratch', 'Ember', 1, 2, 1),
(5, 5, 'Charmeleon', 90, 'Water', 'Grass', 'Stage 1', 'Flame Body', 'Slash', 'Flamethrower', 2, 2, 2),
(6, 6, 'Charizard', 160, 'Water', 'Grass', 'Stage 2', 'Tough Claws', 'Fire Spin', 'Flare Blitz', 3, 2, 4),
(7, 7, 'Squirtle', 60, 'Lightning', 'Fire', 'Basic', 'Torrent', 'Bubble', 'Water Gun', 1, 3, 1),
(8, 8, 'Wartortle', 90, 'Lightning', 'Fire', 'Stage 1', 'Rain Dish', 'Bite', 'Aqua Tail', 2, 3, 2),
(9, 9, 'Blastoise', 160, 'Lightning', 'Fire', 'Stage 2', 'Torrent', 'Hydro Pump', 'Skull Bash', 3, 4, 4),
(10, 10, 'Pikachu', 60, 'Fighting', 'Metal', 'Basic', 'Static', 'Quick Attack', 'Thunderbolt', 1, 5, 1),
(11, 11, 'Raichu', 120, 'Fighting', 'Metal', 'Stage 1', 'Lightning Rod', 'Electro Ball', 'Volt Tackle', 2, 5, 3),
(12, 12, 'Jigglypuff', 70, 'Metal', 'Darkness', 'Basic', 'Cute Charm', 'Pound', 'Sing', 1, 6, 1),
(13, 13, 'Wigglytuff', 110, 'Metal', 'Darkness', 'Stage 1', 'Competitive', 'Double Slap', 'Hyper Voice', 2, 6, 2),
(14, 14, 'Meowth', 60, 'Fighting', 'Darkness', 'Basic', 'Pickup', 'Scratch', 'Pay Day', 1, 7, 1),
(15, 15, 'Persian', 100, 'Fighting', 'Darkness', 'Stage 1', 'Limber', 'Feint Attack', 'Slash', 2, 7, 2),
(16, 1, 'Machop', 60, 'Psychic', 'NULL', 'Basic', 'Guts', 'Low Kick', 'Karate Chop', 1, 8, 1),
(17, 2, 'Machoke', 90, 'Psychic', 'NULL', 'Stage 1', 'No Guard', 'Revenge', 'Cross Chop', 2, 8, 2),
(18, 3, 'Machamp', 150, 'Psychic', 'NULL', 'Stage 2', 'Steadfast', 'Dynamic Punch', 'Close Combat', 3, 8, 4),
(19, 4, 'Zubat', 50, 'Lightning', 'Fighting', 'Basic', 'Inner Focus', 'Leech Life', 'Air Cutter', 1, 9, 1),
(20, 5, 'Golbat', 90, 'Lightning', 'Fighting', 'Stage 1', 'Infiltrator', 'Bite', 'Poison Fang', 2, 9, 2),
(21, 6, 'Gengar', 150, 'Darkness', 'Fighting', 'Stage 2', 'Cursed Body', 'Shadow Ball', 'Hex', 3, 10, 3),
(22, 7, 'Abra', 40, 'Darkness', 'Fighting', 'Basic', 'Synchronize', 'Teleport', 'Psyshock', 1, 1, 1),
(23, 8, 'Kadabra', 70, 'Darkness', 'Fighting', 'Stage 1', 'Magic Guard', 'Confusion', 'Psybeam', 2, 2, 2),
(24, 9, 'Alakazam', 130, 'Darkness', 'Fighting', 'Stage 2', 'Trace', 'Psychic', 'Future Sight', 3, 3, 4),
(25, 10, 'Gastly', 50, 'Darkness', 'Fighting', 'Basic', 'Levitate', 'Lick', 'Night Shade', 1, 4, 1),
(26, 11, 'Haunter', 80, 'Darkness', 'Fighting', 'Stage 1', 'Cursed Body', 'Shadow Punch', 'Dream Eater', 2, 5, 2),
(27, 12, 'Eevee', 60, 'Fighting', 'Psychic', 'Basic', 'Adaptability', 'Tackle', 'Bite', 1, 6, 1),
(28, 13, 'Vaporeon', 130, 'Lightning', 'Fire', 'Stage 1', 'Water Absorb', 'Aqua Ring', 'Hydro Splash', 2, 7, 2),
(29, 14, 'Jolteon', 120, 'Fighting', 'Metal', 'Stage 1', 'Quick Feet', 'Pin Missile', 'Thunder Fang', 1, 8, 3),
(30, 15, 'Flareon', 120, 'Water', 'Grass', 'Stage 1', 'Flash Fire', 'Flame Tail', 'Fire Fang', 1, 9, 3),
(31, 1, 'Snorlax', 160, 'Fighting', 'Ghost', 'Basic', 'Immunity', 'Body Slam', 'Giga Impact', 4, 10, 4),
(32, 2, 'Oddish', 50, 'Fire', 'Water', 'Basic', 'Run Away', 'Absorb', 'Poison Powder', 1, 1, 1),
(33, 3, 'Gloom', 80, 'Fire', 'Water', 'Stage 1', 'Stench', 'Acid', 'Petal Dance', 2, 1, 2),
(34, 4, 'Vileplume', 140, 'Fire', 'Water', 'Stage 2', 'Chlorophyll', 'Moonblast', 'Aromatherapy', 3, 2, 3),
(35, 5, 'Poliwag', 60, 'Grass', 'NULL', 'Basic', 'Water Absorb', 'Bubble', 'Hypnosis', 1, 2, 1),
(36, 6, 'Poliwhirl', 90, 'Grass', 'NULL', 'Stage 1', 'Damp', 'Doubleslap', 'Bubble Beam', 2, 3, 2),
(37, 7, 'Poliwrath', 150, 'Grass', 'NULL', 'Stage 2', 'Water Veil', 'Dynamic Punch', 'Hydro Pump', 3, 4, 4),
(38, 8, 'Magnemite', 60, 'Fire', 'Grass', 'Basic', 'Sturdy', 'Tackle', 'Thunder Shock', 1, 5, 1),
(39, 9, 'Magneton', 90, 'Fire', 'Grass', 'Stage 1', 'Magnet Pull', 'Zap Cannon', 'Tri Attack', 2, 6, 2),
(40, 10, 'Magnetzone', 160, 'Fire', 'Grass', 'Stage 2', 'Analytic', 'Thunderbolt', 'Flash Cannon', 3, 7, 4);

-- SQL INSERT Script for listing_type.csv (Table: listing_type)
INSERT INTO listing_type (listing_type_id, listing_type)
VALUES
(1, 'BuyNow'),
(2, 'Auction');

-- SQL INSERT Script for status_types.csv (Table: status_types)
INSERT INTO status_types (status_type_id, status_type)
VALUES
(1, 'Active'),
(2, 'Sold'),
(3, 'Cancelled'),
(4, 'Pending');

-- SQL INSERT Script for listings.csv (Table: listings) -- FIXED DATE FORMAT
INSERT INTO `listings` (`listing_id`, `user_id`, `buyer_id`, `price`, `status_type_id`, `listing_type_id`, `listing_date`, `updated_at`, `closed_at`)
VALUES
(1, 8, 12, 14.99, 1, 1, '2025-10-01', '2025-10-05', '2025-10-10'),
(2, 4, 22, 19.5, 2, 1, '2025-10-02', '2025-10-04', '2025-10-11'),
(3, 10, 9, 8.75, 1, 2, '2025-10-03', '2025-10-08', '2025-10-12'),
(4, 20, 5, 12.0, 3, 1, '2025-10-04', '2025-10-07', '2025-10-13'),
(5, 25, 30, 25.99, 4, 1, '2025-10-05', '2025-10-09', '2025-10-15'),
(6, 2, 7, 16.0, 1, 2, '2025-10-06', '2025-10-08', '2025-10-14'),
(7, 11, 35, 21.49, 2, 2, '2025-10-07', '2025-10-09', '2025-10-16'),
(8, 13, 40, 9.99, 1, 1, '2025-10-08', '2025-10-10', '2025-10-17'),
(9, 6, 20, 18.5, 3, 1, '2025-10-09', '2025-10-11', '2025-10-18'),
(10, 9, 2, 11.0, 1, 1, '2025-10-10', '2025-10-12', '2025-10-19'),
(11, 3, 28, 22.75, 4, 2, '2025-10-11', '2025-10-13', '2025-10-20'),
(12, 15, 18, 13.25, 2, 2, '2025-10-12', '2025-10-14', '2025-10-21'),
(13, 8, 37, 15.99, 1, 1, '2025-10-13', '2025-10-15', '2025-10-22'),
(14, 22, 19, 27.5, 3, 2, '2025-10-14', '2025-10-16', '2025-10-23'),
(15, 7, 6, 10.49, 2, 1, '2025-10-15', '2025-10-17', '2025-10-24'),
(16, 16, 12, 23.0, 4, 2, '2025-10-16', '2025-10-18', '2025-10-25'),
(17, 9, 3, 18.75, 1, 2, '2025-10-17', '2025-10-19', '2025-10-26'),
(18, 27, 15, 29.99, 2, 1, '2025-10-18', '2025-10-20', '2025-10-27'),
(19, 31, 10, 17.2, 3, 1, '2025-10-19', '2025-10-21', '2025-10-28'),
(20, 5, 25, 30.0, 4, 2, '2025-10-20', '2025-10-22', '2025-10-29');

-- SQL INSERT Script for listing_item.csv (Table: listing_item)
INSERT INTO listing_item (listing_item_id, listing_id, card_id, quantity, price_each)
VALUES
(1, 1, 37, 4, 6.84),
(2, 1, 4, 4, 10.25),
(3, 1, 5, 1, 2.52),
(4, 1, 3, 3, 10.4),
(5, 2, 33, 3, 10.09),
(6, 2, 14, 3, 7.5),
(7, 2, 6, 5, 4.1),
(8, 2, 23, 3, 13.16),
(9, 2, 27, 3, 12.64),
(10, 2, 1, 5, 2.26),
(11, 3, 11, 4, 4.34),
(12, 3, 35, 5, 2.25),
(13, 3, 34, 4, 8.82),
(14, 3, 5, 3, 3.25),
(15, 4, 4, 2, 13.61),
(16, 4, 14, 3, 7.9),
(17, 4, 20, 4, 3.38),
(18, 5, 4, 5, 6.98),
(19, 5, 21, 3, 4.67),
(20, 5, 22, 5, 13.1),
(21, 5, 11, 4, 3.3),
(22, 5, 35, 3, 7.09),
(23, 6, 25, 1, 8.89),
(24, 6, 5, 1, 5.39),
(25, 6, 13, 5, 11.65),
(26, 7, 19, 1, 2.39),
(27, 7, 8, 4, 4.41),
(28, 7, 28, 4, 14.43),
(29, 7, 4, 3, 2.56),
(30, 7, 9, 4, 6.75),
(31, 8, 38, 5, 3.79),
(32, 8, 2, 2, 14.05),
(33, 8, 12, 3, 4.35),
(34, 9, 26, 4, 1.48),
(35, 9, 16, 2, 9.68),
(36, 10, 31, 5, 1.95),
(37, 10, 15, 3, 10.45),
(38, 10, 17, 4, 4.54),
(39, 10, 39, 3, 6.7),
(40, 11, 10, 5, 13.56),
(41, 11, 36, 5, 8.44),
(42, 11, 1, 2, 13.04),
(43, 11, 32, 3, 10.15),
(44, 12, 29, 1, 11.66),
(45, 12, 24, 4, 8.16),
(46, 13, 18, 5, 7.96),
(47, 13, 7, 2, 13.34),
(48, 13, 30, 3, 1.34),
(49, 14, 25, 4, 1.05),
(50, 14, 40, 5, 10.82),
(51, 14, 22, 2, 1.55),
(52, 15, 12, 5, 1.63),
(53, 15, 6, 1, 10.02),
(54, 15, 33, 2, 7.85),
(55, 15, 37, 3, 14.16);

-- SQL INSERT Script for pokemon_card_energy_type.csv (Table: pokemon_card_energy_type)
INSERT INTO pokemon_card_energy_type (pokemon_card_energy_type_id, card_id, energy_type_id)
VALUES
(1, 3, 5),
(2, 7, 2),
(3, 10, 9),
(4, 12, 4),
(5, 15, 7),
(6, 18, 10),
(7, 20, 1),
(8, 22, 6),
(9, 25, 11),
(10, 27, 3),
(11, 30, 8),
(12, 32, 5),
(13, 34, 2),
(14, 35, 9),
(15, 36, 4),
(16, 37, 7),
(17, 38, 10),
(18, 39, 1),
(19, 40, 6),
(20, 5, 8);


-- 13. Create Views

-- View 1: Card Details (Show card information such as card_name, set_name, set_release_date, rarity, illustrator_name)
CREATE VIEW v_pokemon_card_details AS
SELECT
	pc.card_id,
    pc.card_name,
    pc.health_point,
    pc.evolution_stage,
    s.set_name,
    s.set_release_date,
    r.rarity,
    i.illustrator_name
FROM pokemon_card AS pc
JOIN sets AS s
	ON pc.set_id = s.set_id
LEFT JOIN rarity AS r
	ON pc.rarity_id = r.rarity_id
LEFT JOIN illustrators AS i
	ON pc.illustrator_id = i.illustrator_id;
-- Test View 1:
SELECT * FROM v_pokemon_card_details;
	
-- View 2: Listing Summary (seller, buyer, listing, price, status, type)
CREATE VIEW v_listing_summary AS 
SELECT
	l.listing_id,
    l.listing_date,
    l.price,
    st.status_type,
    lt.listing_type,
    seller.user_name_first AS seller_first_name,
    seller.user_name_last AS seller_last_name,
    buyer.user_name_first AS buyer_first_name,
    buyer.user_name_last AS buyer_last_name
FROM listings AS l
JOIN users AS seller
	ON l.user_id = seller.user_id
LEFT JOIN users AS buyer
	ON l.buyer_id = buyer.user_id
JOIN status_types AS st
	ON l.status_type_id = st.status_type_id
JOIN listing_type AS lt
	ON l.listing_type_id = lt.listing_type_id;
-- Test View 2:
SELECT * FROM v_listing_summary;


-- 14. Sample Queries

-- Query 1: (Show all cards under 'Jungle' set with 'Psychic' energy type)
SELECT
    pc.card_id,
    pc.card_name,
    s.set_name,
    et.energy_type
FROM pokemon_card AS pc
JOIN sets AS s
    ON pc.set_id = s.set_id
JOIN pokemon_card_energy_type AS pcet
    ON pc.card_id = pcet.card_id
JOIN energy_type AS et
    ON pcet.energy_type_id = et.energy_type_id
WHERE s.set_name = 'Jungle'
  AND et.energy_type = 'Psychic'
ORDER BY pc.card_name;

-- Query 2:(Show all cards illustrated by 'TOKIYA')
SELECT
    pc.card_id,
    pc.card_name,
    s.set_name,
    i.illustrator_name
FROM pokemon_card AS pc
JOIN illustrators AS i
    ON pc.illustrator_id = i.illustrator_id
JOIN sets AS s
    ON pc.set_id = s.set_id
WHERE i.illustrator_name = 'TOKIYA'
ORDER BY s.set_name, pc.card_name;

-- Query 3: (Show all cards that have been sold)
SELECT DISTINCT
    pc.card_id,
    pc.card_name,
    s.set_name,
    r.rarity,
    l.listing_id,
    l.price,
    l.closed_at
FROM listings AS l
JOIN status_types AS st
    ON l.status_type_id = st.status_type_id
JOIN listing_item AS li
    ON l.listing_id = li.listing_id
JOIN pokemon_card AS pc
    ON li.card_id = pc.card_id
JOIN sets AS s
    ON pc.set_id = s.set_id
JOIN rarity AS r
    ON pc.rarity_id = r.rarity_id
WHERE st.status_type = 'Sold'
ORDER BY l.closed_at DESC, pc.card_name;

-- Query 4: (Show all sets released after 2000 that contain "Ultra Rare" rarity)
SELECT DISTINCT
    s.set_id,
    s.set_name,
    s.set_release_date,
    r.rarity
FROM sets AS s
JOIN pokemon_card AS pc
    ON s.set_id = pc.set_id
JOIN rarity AS r
    ON pc.rarity_id = r.rarity_id
WHERE s.set_release_date > '2000-12-31'
  AND r.rarity = 'Ultra Rare'
ORDER BY s.set_release_date, s.set_name;




