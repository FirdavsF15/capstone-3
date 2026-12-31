USE sys;

# ---------------------------------------------------------------------- #
# Target DBMS:           MySQL                                           #
# Project name:          ClothingStore                                #
# ---------------------------------------------------------------------- #
DROP DATABASE IF EXISTS clothingstore;

CREATE DATABASE IF NOT EXISTS clothingstore;

USE clothingstore;

# ---------------------------------------------------------------------- #
# Tables                                                                 #
# ---------------------------------------------------------------------- #

CREATE TABLE users (
                       user_id INT NOT NULL AUTO_INCREMENT,
                       username VARCHAR(50) NOT NULL,
                       hashed_password VARCHAR(255) NOT NULL,
                       role VARCHAR(50) NOT NULL,
                       PRIMARY KEY (user_id)
);

CREATE TABLE profiles (
                          user_id INT NOT NULL,
                          first_name VARCHAR(50) NOT NULL,
                          last_name VARCHAR(50) NOT NULL,
                          phone VARCHAR(20) NOT NULL,
                          email VARCHAR(200) NOT NULL,
                          address VARCHAR(200) NOT NULL,
                          city VARCHAR(50) NOT NULL,
                          state VARCHAR(50) NOT NULL,
                          zip VARCHAR(20) NOT NULL,
                          PRIMARY KEY (user_id),
                          FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE categories (
                            category_id INT NOT NULL AUTO_INCREMENT,
                            name VARCHAR(100) NOT NULL,
                            description TEXT,
                            PRIMARY KEY (category_id)
);

CREATE TABLE products (
                          product_id INT NOT NULL AUTO_INCREMENT,
                          name VARCHAR(100) NOT NULL,
                          price DECIMAL(10, 2) NOT NULL,
                          category_id INT NOT NULL,
                          description TEXT,
                          subcategory VARCHAR(20),
                          image_url VARCHAR(200),
                          stock INT NOT NULL DEFAULT 0,
                          featured BOOL NOT NULL DEFAULT 0,
                          PRIMARY KEY (product_id),
                          FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
                        order_id INT NOT NULL AUTO_INCREMENT,
                        user_id INT NOT NULL,
                        date DATETIME NOT NULL,
                        address VARCHAR(100) NOT NULL,
                        city VARCHAR(50) NOT NULL,
                        state VARCHAR(50) NOT NULL,
                        zip VARCHAR(20) NOT NULL,
                        shipping_amount DECIMAL(10, 2) NOT NULL DEFAULT 0,
                        PRIMARY KEY (order_id),
                        FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE order_line_items (
                                  order_line_item_id INT NOT NULL AUTO_INCREMENT,
                                  order_id INT NOT NULL,
                                  product_id INT NOT NULL,
                                  sales_price DECIMAL(10, 2) NOT NULL,
                                  quantity INT NOT NULL,
                                  discount DECIMAL(10, 2) NOT NULL DEFAULT 0,
                                  PRIMARY KEY (order_line_item_id),
                                  FOREIGN KEY (order_id) REFERENCES orders(order_id),
                                  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- new tables
CREATE TABLE shopping_cart (
                               cart_item_id INT NOT NULL AUTO_INCREMENT,
                               user_id INT NOT NULL,
                               product_id INT NOT NULL,
                               quantity INT NOT NULL DEFAULT 1,
                               PRIMARY KEY (cart_item_id),
                               UNIQUE KEY uq_cart_user_product (user_id, product_id),
                               FOREIGN KEY (user_id) REFERENCES users(user_id),
                               FOREIGN KEY (product_id) REFERENCES products(product_id)
);


/*  INSERT Users  */
INSERT INTO users (username, hashed_password, role)
VALUES  ('user','$2a$10$NkufUPF3V8dEPSZeo1fzHe9ScBu.LOay9S3N32M84yuUM2OJYEJ/.','ROLE_USER'),
        ('admin','$2a$10$lfQi9jSfhZZhfS6/Kyzv3u3418IgnWXWDQDk7IbcwlCFPgxg9Iud2','ROLE_ADMIN'),
        ('george','$2a$10$lfQi9jSfhZZhfS6/Kyzv3u3418IgnWXWDQDk7IbcwlCFPgxg9Iud2','ROLE_USER');

/* INSERT Profiles */
INSERT INTO profiles (user_id, first_name, last_name, phone, email, address, city, state, zip)
VALUES  (1, 'Peter', 'Parker', '800-555-1234', 'peter.parker@example.com', '789 Resistance Alley', 'Doomstadt', 'Battleworld', '75051'),
        (2, 'Victor', 'Von Doom', '800-555-1212', 'victor.doom@example.com', '456 Castle Doom','Castle Doom','Battleworld','75052'),
        (3, 'James', 'Howlett', '800-555-9876', 'james.howlett@example.com', '123 Wasteland Road','The Wastelands','Battleworld','75051')     ;

/* INSERT Categories */
INSERT INTO categories (name, description)
VALUES  ('Weapons & Technology', 'Salvaged weapons, advanced technology and multiversal gadgets.'),
        ('Armor & Equipment', 'Protective armor, tactical equipment and survival gear.'),
        ('Artifacts & Relics', 'Rare cosmic, mystical and ancient relics from shattered universes.');

/* INSERT Products */
-- Tops (Category 1)
INSERT INTO products (name, price, category_id, description, image_url, stock, featured, subcategory)
VALUES  ('Stark Repulsor Gauntlet', 89.99, 1, 'Recovered Stark Industries gauntlet with a refurbished repulsor core.', 'stark-repulsor-gauntlet.jpg', 25, 1, 'Stark Tech'),
        ('Doom Energy Blaster', 54.99, 1, 'Surplus Latverian energy weapon recovered from a damaged Doombot.', 'doom-energy-blaster.jpg', 40, 1, 'Doom Tech'),
        ('Chitauri Energy Rifle', 19.99, 1, 'Alien rifle salvaged from the ruins of New York.', 'chitauri-energy-rifle.jpg', 100, 1, 'Alien Tech'),
        ('Widow Bite Gauntlets', 19.99, 1, 'Compact electroshock gauntlets from an abandoned spy cache.', 'widow-bite-gauntlets.jpg', 95, 1, 'Spy Tech'),
        ('Pym Particle Discs', 49.99, 1, 'Experimental size-altering discs recovered from a quantum laboratory.', 'pym-particle-discs.jpg', 40, 0, 'Pym Tech'),
        ('Kree Sonic Blaster', 59.99, 1, 'Recovered Kree sonic technology of uncertain origin.', 'kree-sonic-blaster.jpg', 35, 0, 'Alien Tech'),
        ('Cyclops Visor', 44.99, 1, 'Ruby quartz visor salvaged from an alternate Xavier Institute.', 'cyclops-visor.jpg', 30, 0, 'Mutant Tech'),
        ('Winter Soldier Arm', 79.99, 1, 'Recovered cybernetic arm with reinforced alloy plating.', 'winter-soldier-arm.jpg', 25, 1, 'Cybernetics'),
        ('Falcon Wing Pack', 34.99, 1, 'Damaged flight system rebuilt by underground engineers.', 'falcon-wing-pack.jpg', 60, 0, 'Stark Tech'),
        ('Web Shooter Pair', 24.99, 1, 'Mechanical web shooters recovered from a ruined Manhattan.', 'web-shooter-pair.jpg', 70, 0, 'Spider Tech'),
        ('Ultron Processor', 49.99, 1, 'Dormant processor from a destroyed Ultron drone.', 'ultron-processor.jpg', 40, 0, 'AI Tech'),
        ('Wakandan Sonic Spear', 19.99, 1, 'Salvaged spear incorporating Wakandan sonic technology.', 'wakandan-sonic-spear.jpg', 85, 0, 'Wakandan Tech'),
        ('Sentinel Scanner', 32.99, 1, 'Mutant detection module stripped from a disabled Sentinel.', 'sentinel-scanner.jpg', 55, 0, 'Mutant Tech'),
        ('Rocket Plasma Cannon', 64.99, 1, 'Improvised cosmic weapon attributed to a notorious raccoon.', 'rocket-plasma-cannon.jpg', 30, 0, 'Alien Tech'),
        ('TVA TemPad', 39.99, 1, 'Restricted device recovered from a collapsed timeline.', 'tva-tempad.jpg', 40, 0, 'TVA Tech'),


        ('Green Goblin Glider', 64.99, 1, 'Rebuilt glider from an abandoned Oscorp facility.', 'green-goblin-glider.jpg', 20, 0, 'Oscorp Tech'),
        ('Iron Man Arc Reactor', 69.99, 1, 'Recovered miniature reactor from a damaged Stark suit.', 'iron-man-arc-reactor.jpg', 25, 1, 'Stark Tech'),
        ('Mysterio Drone', 74.99, 1, 'Holographic projection drone with refurbished optics.', 'mysterio-drone.jpg', 30, 0, 'Stark Tech');

-- Bottoms (Category 2)
INSERT INTO products (name, price, category_id, description, image_url, stock, featured, subcategory)
VALUES  ('Doomguard Chestplate', 69.99, 2, 'Heavy Latverian armor stripped of its original insignia.', 'doomguard-chestplate.jpg', 50, 1, 'Doom Armor'),
        ('Black Panther Suit', 69.99, 2, 'Damaged vibranium weave suit restored by underground traders.', 'black-panther-suit.jpg', 45, 1, 'Vibranium'),
        ('Iron Man Helmet', 74.99, 2, 'Recovered helmet with a partially functional display.', 'iron-man-helmet.jpg', 45, 1, 'Stark Armor'),
        ('Captain America Shield', 54.99, 2, 'Alternate-universe shield with visible battle damage.', 'captain-america-shield.jpg', 40, 0, 'Vibranium'),
        ('Asgardian Battle Armor', 49.99, 2, 'Forged armor recovered from the ruins of an Asgardian outpost.', 'asgardian-battle-armor.jpg', 35, 0, 'Asgardian'),

        ('X-Men Field Suit', 34.99, 2, 'Reinforced uniform recovered from a mutant resistance cache.', 'x-men-field-suit.jpg', 50, 0, 'Mutant Gear'),



        ('Taskmaster Mask', 54.99, 2, 'Tactical mask with damaged combat recording systems.', 'taskmaster-mask.jpg', 30, 0, 'Tactical Gear'),
        ('SHIELD Tactical Vest', 44.99, 2, 'Protective vest from an abandoned SHIELD bunker.', 'shield-tactical-vest.jpg', 40, 0, 'Tactical Gear'),

        ('Daredevil Armor', 59.99, 2, 'Reinforced red armor recovered from Hell Kitchen.', 'daredevil-armor.jpg', 25, 0, 'Street Gear'),
        ('Ant-Man Helmet', 29.99, 2, 'Quantum-compatible helmet with a refurbished regulator.', 'ant-man-helmet.jpg', 50, 0, 'Pym Gear'),
        ('Moon Knight Cloak', 44.99, 2, 'White ceremonial cloak recovered from a ruined temple.', 'moon-knight-cloak.jpg', 30, 0, 'Mystic Gear'),
        ('War Machine Plating', 64.99, 2, 'Heavy armor plating salvaged from a disabled suit.', 'war-machine-plating.jpg', 40, 0, 'Stark Armor'),
        ('Nova Corps Helmet', 34.99, 2, 'Cosmic patrol helmet recovered from a crashed vessel.', 'nova-corps-helmet.jpg', 35, 0, 'Cosmic Gear'),
        ('Star-Lord Jet Boots', 49.99, 2, 'Refurbished propulsion boots from a Ravager cache.', 'star-lord-jet-boots.jpg', 25, 0, 'Cosmic Gear'),
        ('Doombot Disguise Kit', 39.99, 2, 'Salvaged plating used by travelers to conceal their identity.', 'doombot-disguise-kit.jpg', 45, 0, 'Doom Armor');

-- Shoes (Category 3)
INSERT INTO products (name, price, category_id, description, image_url, stock, featured, subcategory)
VALUES  ('Mjolnir Fragment', 89.99, 3, 'Fragment of an enchanted hammer from a shattered universe.', 'mjolnir-fragment.jpg', 35, 1, 'Asgardian'),
        ('Eye of Agamotto Replica', 79.99, 3, 'Mystic relic of uncertain authenticity from a ruined sanctum.', 'eye-of-agamotto-replica.jpg', 40, 1, 'Mystic Relic'),
        ('Vibranium Shard', 49.99, 3, 'Small piece of rare metal recovered from Wakandan ruins.', 'vibranium-shard.jpg', 60, 1, 'Rare Material'),
        ('Darkhold Page', 49.99, 3, 'Sealed fragment of a forbidden mystical manuscript.', 'darkhold-page.jpg', 55, 1, 'Forbidden Relic'),
        ('Tesseract Fragment', 79.99, 3, 'Inert crystalline fragment from an alternate timeline.', 'tesseract-fragment.jpg', 40, 0, 'Cosmic Relic'),
        ('Sling Ring', 54.99, 3, 'Recovered mystic ring traded by displaced sorcerers.', 'sling-ring.jpg', 50, 0, 'Mystic Relic'),
        ('Infinity Gauntlet Replica', 64.99, 3, 'Decorative gauntlet recovered from a cosmic collector.', 'infinity-gauntlet-replica.jpg', 35, 0, 'Cosmic Relic'),
        ('Uru Metal Ingot', 129.99, 3, 'Rare enchanted metal salvaged from a ruined forge.', 'uru-metal-ingot.jpg', 20, 1, 'Rare Material'),
        ('Kree Star Map', 34.99, 3, 'Ancient navigation chart recovered from an alien archive.', 'kree-star-map.jpg', 45, 0, 'Alien Relic'),
        ('Quantum Realm Sample', 19.99, 3, 'Sealed specimen from an abandoned quantum research site.', 'quantum-realm-sample.jpg', 80, 0, 'Quantum Relic'),
        ('Crown of Doom Replica', 199.99, 3, 'Ornate collectible modeled after the ruler of Battleworld.', 'crown-of-doom-replica.jpg', 25, 0, 'Doom Relic'),
        ('Phoenix Crystal', 44.99, 3, 'Unverified crystal associated with cosmic Phoenix legends.', 'phoenix-crystal.jpg', 30, 0, 'Cosmic Relic'),
        ('Celestial Fragment', 119.99, 3, 'Mysterious mineral recovered from a fallen Celestial.', 'celestial-fragment.jpg', 15, 0, 'Cosmic Relic'),
        ('Loki Rune Stone', 39.99, 3, 'Inscribed stone recovered from an Asgardian vault.', 'loki-rune-stone.jpg', 40, 0, 'Asgardian'),
        ('Book of Vishanti Fragment', 69.99, 3, 'Protected manuscript fragment from a lost sanctum.', 'book-of-vishanti-fragment.jpg', 25, 0, 'Mystic Relic'),
        ('Ten Rings Replica', 99.99, 3, 'Set of recovered ceremonial rings of uncertain origin.', 'ten-rings-replica.jpg', 20, 0, 'Ancient Relic'),
        ('Bifrost Crystal', 99.99, 3, 'Crystalline remnant from a destroyed rainbow bridge.', 'bifrost-crystal.jpg', 30, 0, 'Asgardian'),
        ('Symbiote Sample', 64.99, 3, 'Sealed inert specimen recovered from a research facility.', 'symbiote-sample.jpg', 35, 0, 'Alien Relic'),
        ('Wakandan Royal Seal', 74.99, 3, 'Ceremonial seal from a displaced Wakandan kingdom.', 'wakandan-royal-seal.jpg', 25, 0, 'Ancient Relic'),
        ('Kang Time Core', 109.99, 3, 'Inactive temporal core recovered from a ruined citadel.', 'kang-time-core.jpg', 20, 0, 'Temporal Relic');

-- sample duplicates
INSERT INTO products (name, price, category_id, description, image_url, stock, featured, subcategory)
VALUES  ('Stark Repulsor Gauntlet', 94.99, 1, 'Rare alternate-timeline edition with upgraded alloy casing.', 'stark-repulsor-gauntlet.jpg', 15, 0, 'Stark Tech'),
        ('Doom Energy Blaster', 59.99, 1, 'Alternate Latverian production variant with green casing.', 'doom-energy-blaster.jpg', 25, 0, 'Doom Tech'),
        ('Mjolnir Fragment', 94.99, 3, 'Rare fragment from a different shattered Asgardian timeline.', 'mjolnir-fragment.jpg', 25, 0, 'Asgardian');

-- add shopping cart items
INSERT INTO shopping_cart (user_id, product_id, quantity)
VALUES  (3, 8, 1),
        (3, 10, 1);