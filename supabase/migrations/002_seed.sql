-- Seed Categories
INSERT INTO categories (name, slug, image_url) VALUES
('Brakes', 'brakes', 'https://picsum.photos/300/300?random=1'),
('Engine', 'engine', 'https://picsum.photos/300/300?random=2'),
('Oils & Lubricants', 'oils-lubricants', 'https://picsum.photos/300/300?random=3'),
('Filters', 'filters', 'https://picsum.photos/300/300?random=4'),
('Electrical', 'electrical', 'https://picsum.photos/300/300?random=5'),
('Clutch', 'clutch', 'https://picsum.photos/300/300?random=6'),
('Suspension', 'suspension', 'https://picsum.photos/300/300?random=7'),
('Chain & Sprocket', 'chain-sprocket', 'https://picsum.photos/300/300?random=8'),
('Body Parts', 'body-parts', 'https://picsum.photos/300/300?random=9'),
('Accessories', 'accessories', 'https://picsum.photos/300/300?random=10'),
('Tyres', 'tyres', 'https://picsum.photos/300/300?random=11'),
('Transmission', 'transmission', 'https://picsum.photos/300/300?random=12'),
('Fuel System', 'fuel-system', 'https://picsum.photos/300/300?random=13'),
('Exhaust', 'exhaust', 'https://picsum.photos/300/300?random=14'),
('Cooling', 'cooling', 'https://picsum.photos/300/300?random=15');

-- Seed Products (100 items across 15 categories)

-- BRAKES (7 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Hero Brake Pad Front', 'hero-brake-pad-front', 'Premium brake pads for Hero motorcycles. High friction coefficient.', 349, 499, 50, (SELECT id FROM categories WHERE slug = 'brakes'), 'Hero', 'HERO-BRAKE-001', ARRAY['https://picsum.photos/400/400?random=20', 'https://picsum.photos/400/400?random=21'], true, true),
('Honda CBR Disc Brake', 'honda-cbr-disc-brake', 'Original Honda disc brake assembly with high stopping power', 899, 1299, 30, (SELECT id FROM categories WHERE slug = 'brakes'), 'Honda', 'HONDA-BRAKE-001', ARRAY['https://picsum.photos/400/400?random=22'], true, true),
('Bajaj Pulsar Brake Caliper', 'bajaj-pulsar-brake-caliper', 'Heavy-duty brake caliper for Bajaj Pulsar series', 599, 849, 45, (SELECT id FROM categories WHERE slug = 'brakes'), 'Bajaj', 'BAJAJ-BRAKE-001', ARRAY['https://picsum.photos/400/400?random=23'], false, true),
('TVS Apache Brake Fluid', 'tvs-apache-brake-fluid', 'High-quality brake fluid meeting international standards', 299, 399, 100, (SELECT id FROM categories WHERE slug = 'brakes'), 'TVS', 'TVS-BRAKE-001', ARRAY['https://picsum.photos/400/400?random=24'], false, true),
('Royal Enfield Brake Shoe', 'royal-enfield-brake-shoe', 'Durable brake shoe for Royal Enfield motorcycles', 449, 649, 60, (SELECT id FROM categories WHERE slug = 'brakes'), 'Royal Enfield', 'RE-BRAKE-001', ARRAY['https://picsum.photos/400/400?random=25'], true, true),
('Yamaha FZ Brake Rod', 'yamaha-fz-brake-rod', 'Precision-engineered brake rod for smooth braking', 199, 299, 80, (SELECT id FROM categories WHERE slug = 'brakes'), 'Yamaha', 'YAMAHA-BRAKE-001', ARRAY['https://picsum.photos/400/400?random=26'], false, true),
('Suzuki Brake Spring', 'suzuki-brake-spring', 'Heavy-duty brake spring for Suzuki models', 149, 249, 120, (SELECT id FROM categories WHERE slug = 'brakes'), 'Suzuki', 'SUZUKI-BRAKE-001', ARRAY['https://picsum.photos/400/400?random=27'], false, true),

-- ENGINE (7 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Hero Piston Kit', 'hero-piston-kit', 'High-compression piston kit for enhanced engine performance', 1299, 1899, 25, (SELECT id FROM categories WHERE slug = 'engine'), 'Hero', 'HERO-ENGINE-001', ARRAY['https://picsum.photos/400/400?random=28'], true, true),
('Honda CB Cylinder Head', 'honda-cb-cylinder-head', 'OEM cylinder head with precision engineering', 2499, 3499, 15, (SELECT id FROM categories WHERE slug = 'engine'), 'Honda', 'HONDA-ENGINE-001', ARRAY['https://picsum.photos/400/400?random=29'], true, true),
('Bajaj Pulsar Engine Gasket', 'bajaj-pulsar-engine-gasket', 'Reliable engine gasket for perfect seal', 349, 499, 70, (SELECT id FROM categories WHERE slug = 'engine'), 'Bajaj', 'BAJAJ-ENGINE-001', ARRAY['https://picsum.photos/400/400?random=30'], false, true),
('TVS 100CC Engine Block', 'tvs-100cc-engine-block', 'Complete engine block assembly', 3999, 5599, 12, (SELECT id FROM categories WHERE slug = 'engine'), 'TVS', 'TVS-ENGINE-001', ARRAY['https://picsum.photos/400/400?random=31'], false, true),
('Royal Enfield 500CC Crankshaft', 'royal-enfield-500cc-crankshaft', 'Heavy-duty crankshaft for RE motorcycles', 2199, 2999, 20, (SELECT id FROM categories WHERE slug = 'engine'), 'Royal Enfield', 'RE-ENGINE-001', ARRAY['https://picsum.photos/400/400?random=32'], true, true),
('Yamaha Valve Spring', 'yamaha-valve-spring', 'Precision valve spring for optimal engine timing', 199, 299, 150, (SELECT id FROM categories WHERE slug = 'engine'), 'Yamaha', 'YAMAHA-ENGINE-001', ARRAY['https://picsum.photos/400/400?random=33'], false, true),
('Suzuki Engine Oil Seal', 'suzuki-engine-oil-seal', 'Premium engine oil seal to prevent leaks', 149, 249, 100, (SELECT id FROM categories WHERE slug = 'engine'), 'Suzuki', 'SUZUKI-ENGINE-001', ARRAY['https://picsum.photos/400/400?random=34'], false, true),

-- OILS & LUBRICANTS (8 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Shell Advance 4T 10W30 1L', 'shell-advance-4t-10w30-1l', 'Premium synthetic engine oil for 4-stroke motorcycles', 399, 599, 200, (SELECT id FROM categories WHERE slug = 'oils-lubricants'), 'Shell', 'SHELL-OIL-001', ARRAY['https://picsum.photos/400/400?random=35'], true, true),
('Mobil Super 4T 15W50 1L', 'mobil-super-4t-15w50-1l', 'High-performance mineral engine oil', 349, 499, 180, (SELECT id FROM categories WHERE slug = 'oils-lubricants'), 'Mobil', 'MOBIL-OIL-001', ARRAY['https://picsum.photos/400/400?random=36'], true, true),
('Castrol Power1 20W50 1L', 'castrol-power1-20w50-1l', 'Durable protection for Indian motorcycle brands', 329, 499, 220, (SELECT id FROM categories WHERE slug = 'oils-lubricants'), 'Castrol', 'CASTROL-OIL-001', ARRAY['https://picsum.photos/400/400?random=37'], false, true),
('Chain Lube Spray 200ml', 'chain-lube-spray-200ml', 'Specialized chain lubricant for smooth operation', 149, 249, 150, (SELECT id FROM categories WHERE slug = 'oils-lubricants'), 'Generic', 'GENERIC-CHAIN-001', ARRAY['https://picsum.photos/400/400?random=38'], false, true),
('Gear Oil SAE 90 1L', 'gear-oil-sae-90-1l', 'Premium gear oil for transmission smoothness', 299, 449, 100, (SELECT id FROM categories WHERE slug = 'oils-lubricants'), 'Shell', 'SHELL-GEAR-001', ARRAY['https://picsum.photos/400/400?random=39'], false, true),
('Brake Fluid DOT 3 500ml', 'brake-fluid-dot-3-500ml', 'High boiling point brake fluid for safe braking', 179, 299, 120, (SELECT id FROM categories WHERE slug = 'oils-lubricants'), 'Castrol', 'CASTROL-BRAKE-001', ARRAY['https://picsum.photos/400/400?random=40'], true, true),
('Fork Oil Light Premium 1L', 'fork-oil-light-premium-1l', 'Smooth suspension operation with fork oil', 249, 399, 90, (SELECT id FROM categories WHERE slug = 'oils-lubricants'), 'Mobil', 'MOBIL-FORK-001', ARRAY['https://picsum.photos/400/400?random=41'], false, true),
('Differential Oil 90 500ml', 'differential-oil-90-500ml', 'Smooth differential operation with quality oil', 199, 329, 80, (SELECT id FROM categories WHERE slug = 'oils-lubricants'), 'Shell', 'SHELL-DIFF-001', ARRAY['https://picsum.photos/400/400?random=42'], false, true),

-- FILTERS (8 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Hero Air Filter', 'hero-air-filter', 'Original air filter for clean engine operation', 199, 349, 150, (SELECT id FROM categories WHERE slug = 'filters'), 'Hero', 'HERO-FILTER-001', ARRAY['https://picsum.photos/400/400?random=43'], true, true),
('Honda CB Oil Filter', 'honda-cb-oil-filter', 'Premium oil filter with high filtration capacity', 249, 399, 120, (SELECT id FROM categories WHERE slug = 'filters'), 'Honda', 'HONDA-FILTER-001', ARRAY['https://picsum.photos/400/400?random=44'], true, true),
('Bajaj Pulsar Air Filter Premium', 'bajaj-pulsar-air-filter-premium', 'High-flow air filter for better performance', 229, 349, 140, (SELECT id FROM categories WHERE slug = 'filters'), 'Bajaj', 'BAJAJ-FILTER-001', ARRAY['https://picsum.photos/400/400?random=45'], false, true),
('TVS Fuel Filter', 'tvs-fuel-filter', 'Effective fuel filter for engine protection', 149, 249, 180, (SELECT id FROM categories WHERE slug = 'filters'), 'TVS', 'TVS-FILTER-001', ARRAY['https://picsum.photos/400/400?random=46'], false, true),
('Royal Enfield Classic Air Filter', 'royal-enfield-classic-air-filter', 'Heavy-duty air filter for RE motorcycles', 279, 429, 100, (SELECT id FROM categories WHERE slug = 'filters'), 'Royal Enfield', 'RE-FILTER-001', ARRAY['https://picsum.photos/400/400?random=47'], true, true),
('Yamaha FZ Oil Filter', 'yamaha-fz-oil-filter', 'Precision oil filtration for engine longevity', 259, 399, 110, (SELECT id FROM categories WHERE slug = 'filters'), 'Yamaha', 'YAMAHA-FILTER-001', ARRAY['https://picsum.photos/400/400?random=48'], false, true),
('Suzuki Cabin Air Filter', 'suzuki-cabin-air-filter', 'Fresh air intake with efficient filtration', 199, 329, 130, (SELECT id FROM categories WHERE slug = 'filters'), 'Suzuki', 'SUZUKI-FILTER-001', ARRAY['https://picsum.photos/400/400?random=49'], false, true),
('Universal Foam Air Filter', 'universal-foam-air-filter', 'Reusable foam air filter for various bikes', 129, 219, 200, (SELECT id FROM categories WHERE slug = 'filters'), 'Generic', 'GENERIC-FOAM-001', ARRAY['https://picsum.photos/400/400?random=50'], false, true),

-- ELECTRICAL (8 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Hero Alternator', 'hero-alternator', 'Original alternator for reliable power generation', 1499, 2099, 30, (SELECT id FROM categories WHERE slug = 'electrical'), 'Hero', 'HERO-ALT-001', ARRAY['https://picsum.photos/400/400?random=51'], true, true),
('Honda CB Starter Motor', 'honda-cb-starter-motor', 'Powerful starter motor with high torque', 1899, 2599, 25, (SELECT id FROM categories WHERE slug = 'electrical'), 'Honda', 'HONDA-STARTER-001', ARRAY['https://picsum.photos/400/400?random=52'], true, true),
('Bajaj Pulsar Battery 11A', 'bajaj-pulsar-battery-11a', 'High-capacity motorcycle battery', 799, 1199, 60, (SELECT id FROM categories WHERE slug = 'electrical'), 'Bajaj', 'BAJAJ-BATT-001', ARRAY['https://picsum.photos/400/400?random=53'], true, true),
('TVS Spark Plug NGK', 'tvs-spark-plug-ngk', 'Premium spark plug for efficient combustion', 99, 199, 300, (SELECT id FROM categories WHERE slug = 'electrical'), 'NGK', 'NGK-SPARK-001', ARRAY['https://picsum.photos/400/400?random=54'], false, true),
('Royal Enfield Bullet Regulator', 'royal-enfield-bullet-regulator', 'Heavy-duty voltage regulator', 899, 1299, 40, (SELECT id FROM categories WHERE slug = 'electrical'), 'Royal Enfield', 'RE-REG-001', ARRAY['https://picsum.photos/400/400?random=55'], false, true),
('Yamaha FZ Ignition Coil', 'yamaha-fz-ignition-coil', 'High-performance ignition coil', 649, 899, 70, (SELECT id FROM categories WHERE slug = 'electrical'), 'Yamaha', 'YAMAHA-COIL-001', ARRAY['https://picsum.photos/400/400?random=56'], true, true),
('Suzuki Wiring Harness', 'suzuki-wiring-harness', 'Complete wiring harness for electrical connections', 499, 749, 50, (SELECT id FROM categories WHERE slug = 'electrical'), 'Suzuki', 'SUZUKI-WIRE-001', ARRAY['https://picsum.photos/400/400?random=57'], false, true),
('Universal LED Headlight', 'universal-led-headlight', 'Bright LED headlight for modern bikes', 799, 1299, 80, (SELECT id FROM categories WHERE slug = 'electrical'), 'Generic', 'GENERIC-LED-001', ARRAY['https://picsum.photos/400/400?random=58'], true, true),

-- CLUTCH (7 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Hero Clutch Plate', 'hero-clutch-plate', 'Original clutch plate for smooth gear changes', 449, 699, 80, (SELECT id FROM categories WHERE slug = 'clutch'), 'Hero', 'HERO-CLUTCH-001', ARRAY['https://picsum.photos/400/400?random=59'], true, true),
('Honda CB Clutch Cable', 'honda-cb-clutch-cable', 'Flexible clutch cable with perfect tension control', 199, 349, 100, (SELECT id FROM categories WHERE slug = 'clutch'), 'Honda', 'HONDA-CLUTCH-CABLE', ARRAY['https://picsum.photos/400/400?random=60'], false, true),
('Bajaj Pulsar Clutch Spring', 'bajaj-pulsar-clutch-spring', 'Durable clutch spring for efficient operation', 129, 229, 150, (SELECT id FROM categories WHERE slug = 'clutch'), 'Bajaj', 'BAJAJ-CLUTCH-SPRING', ARRAY['https://picsum.photos/400/400?random=61'], false, true),
('TVS Clutch Hub Assembly', 'tvs-clutch-hub-assembly', 'Complete clutch hub with all components', 699, 999, 50, (SELECT id FROM categories WHERE slug = 'clutch'), 'TVS', 'TVS-CLUTCH-HUB', ARRAY['https://picsum.photos/400/400?random=62'], false, true),
('Royal Enfield Clutch Disc Kit', 'royal-enfield-clutch-disc-kit', 'Premium clutch disc kit for RE motorcycles', 899, 1299, 40, (SELECT id FROM categories WHERE slug = 'clutch'), 'Royal Enfield', 'RE-CLUTCH-KIT', ARRAY['https://picsum.photos/400/400?random=63'], true, true),
('Yamaha FZ Clutch Lever', 'yamaha-fz-clutch-lever', 'Ergonomic clutch lever for comfortable operation', 149, 249, 120, (SELECT id FROM categories WHERE slug = 'clutch'), 'Yamaha', 'YAMAHA-CLUTCH-LEVER', ARRAY['https://picsum.photos/400/400?random=64'], false, true),
('Suzuki Clutch Bearing', 'suzuki-clutch-bearing', 'Precision clutch bearing for smooth engagement', 249, 399, 90, (SELECT id FROM categories WHERE slug = 'clutch'), 'Suzuki', 'SUZUKI-CLUTCH-BEARING', ARRAY['https://picsum.photos/400/400?random=65'], false, true),

-- SUSPENSION (7 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Hero Front Shock Absorber', 'hero-front-shock-absorber', 'Smooth suspension with excellent damping', 1199, 1699, 35, (SELECT id FROM categories WHERE slug = 'suspension'), 'Hero', 'HERO-SHOCK-001', ARRAY['https://picsum.photos/400/400?random=66'], true, true),
('Honda CB Rear Monoshock', 'honda-cb-rear-monoshock', 'Premium monoshock for comfortable ride', 1899, 2699, 25, (SELECT id FROM categories WHERE slug = 'suspension'), 'Honda', 'HONDA-MONOSHOCK-001', ARRAY['https://picsum.photos/400/400?random=67'], true, true),
('Bajaj Pulsar Suspension Spring', 'bajaj-pulsar-suspension-spring', 'Heavy-duty suspension spring', 349, 549, 100, (SELECT id FROM categories WHERE slug = 'suspension'), 'Bajaj', 'BAJAJ-SUSP-SPRING', ARRAY['https://picsum.photos/400/400?random=68'], false, true),
('TVS Fork Tube', 'tvs-fork-tube', 'Precision fork tube for front suspension', 799, 1199, 60, (SELECT id FROM categories WHERE slug = 'suspension'), 'TVS', 'TVS-FORK-TUBE', ARRAY['https://picsum.photos/400/400?random=69'], false, true),
('Royal Enfield Rear Damper', 'royal-enfield-rear-damper', 'Heavy-duty rear damper for RE motorcycles', 1299, 1899, 30, (SELECT id FROM categories WHERE slug = 'suspension'), 'Royal Enfield', 'RE-DAMPER-001', ARRAY['https://picsum.photos/400/400?random=70'], true, true),
('Yamaha FZ Suspension Arm', 'yamaha-fz-suspension-arm', 'Durable suspension arm with precision fit', 649, 999, 50, (SELECT id FROM categories WHERE slug = 'suspension'), 'Yamaha', 'YAMAHA-SUSP-ARM', ARRAY['https://picsum.photos/400/400?random=71'], false, true),
('Suzuki Shock Mount Bracket', 'suzuki-shock-mount-bracket', 'Heavy-duty shock mount for secure suspension', 249, 399, 110, (SELECT id FROM categories WHERE slug = 'suspension'), 'Suzuki', 'SUZUKI-MOUNT-BRACKET', ARRAY['https://picsum.photos/400/400?random=72'], false, true),

-- CHAIN & SPROCKET (8 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Hero HD Chain 530', 'hero-hd-chain-530', 'High-strength chain for power transmission', 599, 899, 70, (SELECT id FROM categories WHERE slug = 'chain-sprocket'), 'Hero', 'HERO-CHAIN-001', ARRAY['https://picsum.photos/400/400?random=73'], true, true),
('Honda CB Front Sprocket', 'honda-cb-front-sprocket', 'Precision-cut front sprocket', 149, 249, 150, (SELECT id FROM categories WHERE slug = 'chain-sprocket'), 'Honda', 'HONDA-SPROCKET-001', ARRAY['https://picsum.photos/400/400?random=74'], false, true),
('Bajaj Pulsar Rear Sprocket', 'bajaj-pulsar-rear-sprocket', 'Durable rear sprocket for smooth power delivery', 349, 549, 100, (SELECT id FROM categories WHERE slug = 'chain-sprocket'), 'Bajaj', 'BAJAJ-SPROCKET-001', ARRAY['https://picsum.photos/400/400?random=75'], false, true),
('TVS Chain Sprocket Kit', 'tvs-chain-sprocket-kit', 'Complete chain and sprocket kit', 1199, 1699, 40, (SELECT id FROM categories WHERE slug = 'chain-sprocket'), 'TVS', 'TVS-CHAIN-KIT', ARRAY['https://picsum.photos/400/400?random=76'], true, true),
('Royal Enfield Chain Guard', 'royal-enfield-chain-guard', 'Heavy-duty chain guard for RE motorcycles', 449, 699, 60, (SELECT id FROM categories WHERE slug = 'chain-sprocket'), 'Royal Enfield', 'RE-CHAIN-GUARD', ARRAY['https://picsum.photos/400/400?random=77'], false, true),
('Yamaha FZ Roller Chain', 'yamaha-fz-roller-chain', 'Precision roller chain for smooth operation', 399, 599, 85, (SELECT id FROM categories WHERE slug = 'chain-sprocket'), 'Yamaha', 'YAMAHA-CHAIN-001', ARRAY['https://picsum.photos/400/400?random=78'], true, true),
('Suzuki Sprocket Nut Bolt Set', 'suzuki-sprocket-nut-bolt-set', 'Complete fastening kit for sprockets', 99, 179, 300, (SELECT id FROM categories WHERE slug = 'chain-sprocket'), 'Suzuki', 'SUZUKI-SPROCKET-BOLT', ARRAY['https://picsum.photos/400/400?random=79'], false, true),
('Chain Cleaner Degreaser', 'chain-cleaner-degreaser', 'Effective chain cleaner for maintenance', 149, 249, 120, (SELECT id FROM categories WHERE slug = 'chain-sprocket'), 'Generic', 'GENERIC-CLEANER-001', ARRAY['https://picsum.photos/400/400?random=80'], false, true),

-- BODY PARTS (8 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Hero Front Fender', 'hero-front-fender', 'Durable front fender with perfect fit', 449, 699, 60, (SELECT id FROM categories WHERE slug = 'body-parts'), 'Hero', 'HERO-FENDER-001', ARRAY['https://picsum.photos/400/400?random=81'], true, true),
('Honda CB Fuel Tank', 'honda-cb-fuel-tank', 'Lightweight fuel tank with high capacity', 2499, 3499, 15, (SELECT id FROM categories WHERE slug = 'body-parts'), 'Honda', 'HONDA-TANK-001', ARRAY['https://picsum.photos/400/400?random=82'], true, true),
('Bajaj Pulsar Side Cover', 'bajaj-pulsar-side-cover', 'Perfect-fit side cover with precise engineering', 299, 449, 90, (SELECT id FROM categories WHERE slug = 'body-parts'), 'Bajaj', 'BAJAJ-COVER-001', ARRAY['https://picsum.photos/400/400?random=83'], false, true),
('TVS Headlight Cowl', 'tvs-headlight-cowl', 'Stylish headlight cowl for protection', 399, 599, 70, (SELECT id FROM categories WHERE slug = 'body-parts'), 'TVS', 'TVS-COWL-001', ARRAY['https://picsum.photos/400/400?random=84'], false, true),
('Royal Enfield Rear Mudguard', 'royal-enfield-rear-mudguard', 'Heavy-duty rear mudguard for RE motorcycles', 599, 899, 45, (SELECT id FROM categories WHERE slug = 'body-parts'), 'Royal Enfield', 'RE-MUDGUARD-001', ARRAY['https://picsum.photos/400/400?random=85'], true, true),
('Yamaha FZ Front Bumper', 'yamaha-fz-front-bumper', 'Impact-resistant front bumper', 349, 549, 80, (SELECT id FROM categories WHERE slug = 'body-parts'), 'Yamaha', 'YAMAHA-BUMPER-001', ARRAY['https://picsum.photos/400/400?random=86'], false, true),
('Suzuki Tail Lamp Bracket', 'suzuki-tail-lamp-bracket', 'Secure tail lamp mounting bracket', 149, 249, 130, (SELECT id FROM categories WHERE slug = 'body-parts'), 'Suzuki', 'SUZUKI-BRACKET-001', ARRAY['https://picsum.photos/400/400?random=87'], false, true),
('Sport Visor Windscreen', 'sport-visor-windscreen', 'Modern sport visor for wind protection', 899, 1399, 50, (SELECT id FROM categories WHERE slug = 'body-parts'), 'Generic', 'GENERIC-VISOR-001', ARRAY['https://picsum.photos/400/400?random=88'], true, true),

-- ACCESSORIES (10 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Motorcycle Bike Cover', 'motorcycle-bike-cover', 'Waterproof bike cover for protection', 349, 549, 100, (SELECT id FROM categories WHERE slug = 'accessories'), 'Generic', 'GENERIC-COVER-001', ARRAY['https://picsum.photos/400/400?random=89'], true, true),
('Digital Speedometer LCD', 'digital-speedometer-lcd', 'Accurate digital speedometer display', 399, 649, 80, (SELECT id FROM categories WHERE slug = 'accessories'), 'Generic', 'GENERIC-SPEED-001', ARRAY['https://picsum.photos/400/400?random=90'], true, true),
('Mobile Phone Holder Mount', 'mobile-phone-holder-mount', 'Universal phone holder for navigation', 199, 349, 150, (SELECT id FROM categories WHERE slug = 'accessories'), 'Generic', 'GENERIC-HOLDER-001', ARRAY['https://picsum.photos/400/400?random=91'], true, true),
('Riding Gloves Leather Premium', 'riding-gloves-leather-premium', 'Premium leather riding gloves', 699, 1099, 60, (SELECT id FROM categories WHERE slug = 'accessories'), 'Generic', 'GENERIC-GLOVES-001', ARRAY['https://picsum.photos/400/400?random=92'], true, true),
('Helmet Visor with Lens', 'helmet-visor-with-lens', 'Clear helmet visor replacement lens', 299, 499, 90, (SELECT id FROM categories WHERE slug = 'accessories'), 'Generic', 'GENERIC-LENS-001', ARRAY['https://picsum.photos/400/400?random=93'], false, true),
('LED Tail Light Assembly', 'led-tail-light-assembly', 'Bright LED tail light assembly', 799, 1299, 70, (SELECT id FROM categories WHERE slug = 'accessories'), 'Generic', 'GENERIC-TAIL-001', ARRAY['https://picsum.photos/400/400?random=94'], true, true),
('Handlebar Grips Rubber', 'handlebar-grips-rubber', 'Comfortable rubber handlebar grips', 149, 249, 200, (SELECT id FROM categories WHERE slug = 'accessories'), 'Generic', 'GENERIC-GRIPS-001', ARRAY['https://picsum.photos/400/400?random=95'], false, true),
('Side Mirror Pair Set', 'side-mirror-pair-set', 'High-quality side mirrors', 349, 549, 100, (SELECT id FROM categories WHERE slug = 'accessories'), 'Generic', 'GENERIC-MIRROR-001', ARRAY['https://picsum.photos/400/400?random=96'], true, true),
('Horn Electric 6V', 'horn-electric-6v', 'Loud electric horn for safety', 149, 249, 120, (SELECT id FROM categories WHERE slug = 'accessories'), 'Generic', 'GENERIC-HORN-001', ARRAY['https://picsum.photos/400/400?random=97'], false, true),
('Mudflap Set 2PCS', 'mudflap-set-2pcs', 'Heavy-duty mudflap protection', 199, 349, 110, (SELECT id FROM categories WHERE slug = 'accessories'), 'Generic', 'GENERIC-MUDFLAP-001', ARRAY['https://picsum.photos/400/400?random=98'], false, true),

-- TYRES (7 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('MRF ZLX 100/90-18 Tyre', 'mrf-zlx-100-90-18-tyre', 'Premium tubeless tyre for maximum grip', 2499, 3499, 35, (SELECT id FROM categories WHERE slug = 'tyres'), 'MRF', 'MRF-TYRE-001', ARRAY['https://picsum.photos/400/400?random=99'], true, true),
('Ceat Gripp 90/100-18 Tyre', 'ceat-gripp-90-100-18-tyre', 'Reliable tyre with superior grip', 1999, 2799, 45, (SELECT id FROM categories WHERE slug = 'tyres'), 'Ceat', 'CEAT-TYRE-001', ARRAY['https://picsum.photos/400/400?random=100'], false, true),
('Titan Tyreride 80/100-18', 'titan-tyreride-80-100-18', 'Durable tyre for Indian roads', 1699, 2399, 55, (SELECT id FROM categories WHERE slug = 'tyres'), 'Titan', 'TITAN-TYRE-001', ARRAY['https://picsum.photos/400/400?random=101'], true, true),
('Goodyear Assurance 100/90-18', 'goodyear-assurance-100-90-18', 'International-quality tyre', 2899, 3999, 30, (SELECT id FROM categories WHERE slug = 'tyres'), 'Goodyear', 'GOODYEAR-TYRE-001', ARRAY['https://picsum.photos/400/400?random=102'], true, true),
('Bridgestone TW200 80/90-21', 'bridgestone-tw200-80-90-21', 'Adventure tyre for off-road use', 2199, 3099, 25, (SELECT id FROM categories WHERE slug = 'tyres'), 'Bridgestone', 'BRIDGE-TYRE-001', ARRAY['https://picsum.photos/400/400?random=103'], false, true),
('TVS Pitstop Tube 90/90-18', 'tvs-pitstop-tube-90-90-18', 'Quality tube for tyre protection', 299, 449, 120, (SELECT id FROM categories WHERE slug = 'tyres'), 'TVS', 'TVS-TUBE-001', ARRAY['https://picsum.photos/400/400?random=104'], false, true),
('Tyre Puncture Sealant 100ml', 'tyre-puncture-sealant-100ml', 'Quick tire repair sealant', 149, 249, 200, (SELECT id FROM categories WHERE slug = 'tyres'), 'Generic', 'GENERIC-SEALANT-001', ARRAY['https://picsum.photos/400/400?random=105'], true, true),

-- TRANSMISSION (7 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Hero Gearbox Complete', 'hero-gearbox-complete', 'Heavy-duty gearbox assembly', 3499, 4999, 18, (SELECT id FROM categories WHERE slug = 'transmission'), 'Hero', 'HERO-GEARBOX-001', ARRAY['https://picsum.photos/400/400?random=106'], true, true),
('Honda CB Gear Shift Shaft', 'honda-cb-gear-shift-shaft', 'Precision-engineered gear shaft', 499, 749, 70, (SELECT id FROM categories WHERE slug = 'transmission'), 'Honda', 'HONDA-GEAR-SHAFT', ARRAY['https://picsum.photos/400/400?random=107'], false, true),
('Bajaj Pulsar Transmission Oil', 'bajaj-pulsar-transmission-oil', 'Specialized transmission fluid', 199, 329, 140, (SELECT id FROM categories WHERE slug = 'transmission'), 'Bajaj', 'BAJAJ-TRANS-OIL', ARRAY['https://picsum.photos/400/400?random=108'], false, true),
('TVS Gear Lever Nut', 'tvs-gear-lever-nut', 'Secure gear lever fastening', 49, 99, 500, (SELECT id FROM categories WHERE slug = 'transmission'), 'TVS', 'TVS-GEAR-NUT', ARRAY['https://picsum.photos/400/400?random=109'], false, true),
('Royal Enfield Transmission Bell', 'royal-enfield-transmission-bell', 'Heavy-duty transmission bell', 899, 1299, 40, (SELECT id FROM categories WHERE slug = 'transmission'), 'Royal Enfield', 'RE-TRANS-BELL', ARRAY['https://picsum.photos/400/400?random=110'], true, true),
('Yamaha FZ Shifter Drum', 'yamaha-fz-shifter-drum', 'Precision shifter mechanism', 549, 799, 50, (SELECT id FROM categories WHERE slug = 'transmission'), 'Yamaha', 'YAMAHA-SHIFTER', ARRAY['https://picsum.photos/400/400?random=111'], false, true),
('Suzuki Transmission Seal Kit', 'suzuki-transmission-seal-kit', 'Complete seal kit for transmission', 299, 449, 100, (SELECT id FROM categories WHERE slug = 'transmission'), 'Suzuki', 'SUZUKI-SEAL-KIT', ARRAY['https://picsum.photos/400/400?random=112'], false, true),

-- FUEL SYSTEM (7 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Hero Carburetor Assembly', 'hero-carburetor-assembly', 'Original carburetor for fuel mixing', 799, 1199, 50, (SELECT id FROM categories WHERE slug = 'fuel-system'), 'Hero', 'HERO-CARB-001', ARRAY['https://picsum.photos/400/400?random=113'], true, true),
('Honda CB Fuel Pump', 'honda-cb-fuel-pump', 'High-pressure fuel pump for efficient delivery', 1099, 1599, 35, (SELECT id FROM categories WHERE slug = 'fuel-system'), 'Honda', 'HONDA-FUEL-PUMP', ARRAY['https://picsum.photos/400/400?random=114'], true, true),
('Bajaj Pulsar Fuel Line Hose', 'bajaj-pulsar-fuel-line-hose', 'Durable fuel line hose', 149, 249, 160, (SELECT id FROM categories WHERE slug = 'fuel-system'), 'Bajaj', 'BAJAJ-FUEL-HOSE', ARRAY['https://picsum.photos/400/400?random=115'], false, true),
('TVS Fuel Petcock Valve', 'tvs-fuel-petcock-valve', 'Reliable fuel flow control', 249, 399, 100, (SELECT id FROM categories WHERE slug = 'fuel-system'), 'TVS', 'TVS-PETCOCK-001', ARRAY['https://picsum.photos/400/400?random=116'], false, true),
('Royal Enfield Fuel Tank Breather', 'royal-enfield-fuel-tank-breather', 'Pressure relief for fuel tank', 99, 179, 200, (SELECT id FROM categories WHERE slug = 'fuel-system'), 'Royal Enfield', 'RE-BREATHER-001', ARRAY['https://picsum.photos/400/400?random=117'], true, true),
('Yamaha FZ Injector Nozzle', 'yamaha-fz-injector-nozzle', 'Precision fuel injector', 599, 899, 60, (SELECT id FROM categories WHERE slug = 'fuel-system'), 'Yamaha', 'YAMAHA-INJECTOR', ARRAY['https://picsum.photos/400/400?random=118'], false, true),
('Suzuki Fuel Filter Bowl', 'suzuki-fuel-filter-bowl', 'Effective fuel settling bowl', 199, 329, 120, (SELECT id FROM categories WHERE slug = 'fuel-system'), 'Suzuki', 'SUZUKI-FILTER-BOWL', ARRAY['https://picsum.photos/400/400?random=119'], false, true),

-- EXHAUST (7 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Hero Silencer Can', 'hero-silencer-can', 'Original silencer with noise control', 599, 899, 60, (SELECT id FROM categories WHERE slug = 'exhaust'), 'Hero', 'HERO-SILENCER-001', ARRAY['https://picsum.photos/400/400?random=120'], true, true),
('Honda CB Exhaust Pipe', 'honda-cb-exhaust-pipe', 'Chrome-plated exhaust pipe', 799, 1199, 45, (SELECT id FROM categories WHERE slug = 'exhaust'), 'Honda', 'HONDA-EXHAUST-001', ARRAY['https://picsum.photos/400/400?random=121'], true, true),
('Bajaj Pulsar Muffler Assembly', 'bajaj-pulsar-muffler-assembly', 'Performance muffler with deep tone', 699, 999, 50, (SELECT id FROM categories WHERE slug = 'exhaust'), 'Bajaj', 'BAJAJ-MUFFLER-001', ARRAY['https://picsum.photos/400/400?random=122'], false, true),
('TVS Exhaust Gasket', 'tvs-exhaust-gasket', 'Perfect seal for exhaust junction', 99, 179, 300, (SELECT id FROM categories WHERE slug = 'exhaust'), 'TVS', 'TVS-EXHAUST-GASKET', ARRAY['https://picsum.photos/400/400?random=123'], false, true),
('Royal Enfield Classic Exhausts', 'royal-enfield-classic-exhausts', 'Heavy-duty RE motorcycle exhaust', 1299, 1899, 30, (SELECT id FROM categories WHERE slug = 'exhaust'), 'Royal Enfield', 'RE-EXHAUST-001', ARRAY['https://picsum.photos/400/400?random=124'], true, true),
('Yamaha FZ Tail Pipe', 'yamaha-fz-tail-pipe', 'Performance tail pipe design', 499, 749, 70, (SELECT id FROM categories WHERE slug = 'exhaust'), 'Yamaha', 'YAMAHA-TAILPIPE', ARRAY['https://picsum.photos/400/400?random=125'], false, true),
('Suzuki Exhaust Hanger Rubber', 'suzuki-exhaust-hanger-rubber', 'Vibration-damping exhaust hanger', 99, 179, 250, (SELECT id FROM categories WHERE slug = 'exhaust'), 'Suzuki', 'SUZUKI-HANGER-001', ARRAY['https://picsum.photos/400/400?random=126'], false, true),

-- COOLING (8 products)
INSERT INTO products (name, slug, description, price, mrp, stock_quantity, category_id, brand, sku, images, is_featured, is_active) VALUES
('Hero Radiator Assembly', 'hero-radiator-assembly', 'Efficient heat dissipation radiator', 1499, 2099, 25, (SELECT id FROM categories WHERE slug = 'cooling'), 'Hero', 'HERO-RADIATOR-001', ARRAY['https://picsum.photos/400/400?random=127'], true, true),
('Honda CB Cooling Fan Motor', 'honda-cb-cooling-fan-motor', 'Powerful cooling fan for temperature control', 899, 1299, 40, (SELECT id FROM categories WHERE slug = 'cooling'), 'Honda', 'HONDA-FAN-001', ARRAY['https://picsum.photos/400/400?random=128'], true, true),
('Bajaj Pulsar Coolant Hose', 'bajaj-pulsar-coolant-hose', 'High-temperature resistant hose', 199, 329, 120, (SELECT id FROM categories WHERE slug = 'cooling'), 'Bajaj', 'BAJAJ-COOLANT-HOSE', ARRAY['https://picsum.photos/400/400?random=129'], false, true),
('TVS Thermostat', 'tvs-thermostat', 'Precise temperature control thermostat', 349, 549, 80, (SELECT id FROM categories WHERE slug = 'cooling'), 'TVS', 'TVS-THERMOSTAT-001', ARRAY['https://picsum.photos/400/400?random=130'], false, true),
('Royal Enfield Water Pump', 'royal-enfield-water-pump', 'Heavy-duty water pump for RE motorcycles', 1199, 1699, 35, (SELECT id FROM categories WHERE slug = 'cooling'), 'Royal Enfield', 'RE-WATER-PUMP', ARRAY['https://picsum.photos/400/400?random=131'], true, true),
('Yamaha FZ Radiator Cap', 'yamaha-fz-radiator-cap', 'Pressure-relief radiator cap', 149, 249, 150, (SELECT id FROM categories WHERE slug = 'cooling'), 'Yamaha', 'YAMAHA-RAD-CAP', ARRAY['https://picsum.photos/400/400?random=132'], false, true),
('Suzuki Coolant Leak Sealant', 'suzuki-coolant-leak-sealant', 'Emergency coolant system sealant', 199, 349, 100, (SELECT id FROM categories WHERE slug = 'cooling'), 'Suzuki', 'SUZUKI-SEALANT-001', ARRAY['https://picsum.photos/400/400?random=133'], false, true),
('Motul Engine Coolant 1L', 'motul-engine-coolant-1l', 'Premium synthetic engine coolant', 399, 599, 90, (SELECT id FROM categories WHERE slug = 'cooling'), 'Motul', 'MOTUL-COOLANT-001', ARRAY['https://picsum.photos/400/400?random=134'], true, true);

-- Mark some products as featured
UPDATE products SET is_featured = true WHERE brand IN ('Hero', 'Honda', 'Royal Enfield', 'Yamaha') LIMIT 15;
