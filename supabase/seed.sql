-- ============================================================
-- SpareParts — Seed Data
-- 15 categories, 100+ products
-- ============================================================

-- ============================================================
-- CATEGORIES
-- ============================================================
INSERT INTO categories (id, name, slug, image_url) VALUES
  ('cat-brake-0001-0001-000000000001', 'Brakes',              'brakes',           'https://picsum.photos/seed/brakes/400/300'),
  ('cat-engin-0001-0001-000000000002', 'Engine',              'engine',           'https://picsum.photos/seed/engine/400/300'),
  ('cat-oils0-0001-0001-000000000003', 'Oils & Lubricants',   'oils-lubricants',  'https://picsum.photos/seed/oils/400/300'),
  ('cat-filtr-0001-0001-000000000004', 'Filters',             'filters',          'https://picsum.photos/seed/filters/400/300'),
  ('cat-elect-0001-0001-000000000005', 'Electrical',          'electrical',       'https://picsum.photos/seed/electrical/400/300'),
  ('cat-clutc-0001-0001-000000000006', 'Clutch',              'clutch',           'https://picsum.photos/seed/clutch/400/300'),
  ('cat-suspe-0001-0001-000000000007', 'Suspension',          'suspension',       'https://picsum.photos/seed/suspension/400/300'),
  ('cat-chain-0001-0001-000000000008', 'Chain & Sprocket',    'chain-sprocket',   'https://picsum.photos/seed/chain/400/300'),
  ('cat-body0-0001-0001-000000000009', 'Body Parts',          'body-parts',       'https://picsum.photos/seed/bodyparts/400/300'),
  ('cat-acces-0001-0001-000000000010', 'Accessories',         'accessories',      'https://picsum.photos/seed/accessories/400/300'),
  ('cat-tyre0-0001-0001-000000000011', 'Tyres',               'tyres',            'https://picsum.photos/seed/tyres/400/300'),
  ('cat-trans-0001-0001-000000000012', 'Transmission',        'transmission',     'https://picsum.photos/seed/transmission/400/300'),
  ('cat-fuels-0001-0001-000000000013', 'Fuel System',         'fuel-system',      'https://picsum.photos/seed/fuelsystem/400/300'),
  ('cat-exhau-0001-0001-000000000014', 'Exhaust',             'exhaust',          'https://picsum.photos/seed/exhaust/400/300'),
  ('cat-cooli-0001-0001-000000000015', 'Cooling',             'cooling',          'https://picsum.photos/seed/cooling/400/300');

-- ============================================================
-- HELPER: image array shorthand
-- ============================================================
-- All images use picsum with a seed derived from SKU for consistency

-- ============================================================
-- BRAKES (8 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-brak-0001-0001-000000000001','Front Disc Brake Pads',
 'High-performance sintered front disc brake pads for reliable stopping power. Compatible with most 100-200cc disc brake bikes. Heat-resistant compound for consistent braking in all conditions.',
 349, 449, 85, 'cat-brake-0001-0001-000000000001', 'Bosch',
 ARRAY['Hero Splendor','Honda Activa 5G','Bajaj Pulsar 150','TVS Apache RTR 160'],
 'BRK-DISC-FRT-001', 'front-disc-brake-pads-prod-brak',
 ARRAY['https://picsum.photos/seed/brkpad1/400/400','https://picsum.photos/seed/brkpad1b/400/400'],
 true, 320),

('prod-brak-0001-0001-000000000002','Rear Drum Brake Shoes',
 'OEM-quality rear drum brake shoes with high-friction lining. Ensures smooth and progressive braking. Suitable for 100-125cc commuter bikes.',
 199, 260, 120, 'cat-brake-0001-0001-000000000001', 'Sundaram',
 ARRAY['Hero Splendor','Hero HF Deluxe','Honda CB Shine','TVS Star City'],
 'BRK-DRUM-RR-001', 'rear-drum-brake-shoes-prod-brak',
 ARRAY['https://picsum.photos/seed/brkshoe1/400/400'],
 false, 280),

('prod-brak-0001-0001-000000000003','Brake Cable Front',
 'Durable stainless steel inner wire with PVC outer casing. Universal fit for most 100-150cc motorcycles. Pre-stretched for consistent feel.',
 149, 199, 200, 'cat-brake-0001-0001-000000000001', 'Pricol',
 ARRAY['Hero Splendor','Honda CD 110','Bajaj CT 100','TVS Star City'],
 'BRK-CBL-FRT-001', 'brake-cable-front-prod-brak',
 ARRAY['https://picsum.photos/seed/brkcbl1/400/400'],
 false, 150),

('prod-brak-0001-0001-000000000004','Brake Cable Rear',
 'Heavy-duty rear brake cable with smooth operation. Rust-resistant coating for long service life.',
 179, 230, 180, 'cat-brake-0001-0001-000000000001', 'Pricol',
 ARRAY['Hero Splendor','Hero HF Deluxe','Bajaj CT 100','Honda CD 110'],
 'BRK-CBL-RR-001', 'brake-cable-rear-prod-brak',
 ARRAY['https://picsum.photos/seed/brkcbl2/400/400'],
 false, 165),

('prod-brak-0001-0001-000000000005','Master Cylinder Assembly',
 'Front hydraulic master cylinder with reservoir. Precision-machined bore for leak-free operation. Compatible with 12mm bore disc brakes.',
 599, 799, 45, 'cat-brake-0001-0001-000000000001', 'Sunstar',
 ARRAY['Bajaj Pulsar 150','Bajaj Pulsar 180','TVS Apache RTR 160','Honda CB Hornet'],
 'BRK-MCY-001', 'master-cylinder-assembly-prod-brak',
 ARRAY['https://picsum.photos/seed/brkmcy/400/400','https://picsum.photos/seed/brkmcy2/400/400'],
 false, 480),

('prod-brak-0001-0001-000000000006','Brake Fluid DOT3 500ml',
 'Premium quality DOT3 hydraulic brake fluid. High boiling point for fade-free braking. Compatible with all rubber seals and metallic components.',
 189, 250, 150, 'cat-brake-0001-0001-000000000001', 'Castrol',
 ARRAY['Universal'],
 'BRK-FLD-DOT3-500', 'brake-fluid-dot3-500ml-prod-brak',
 ARRAY['https://picsum.photos/seed/brkfld/400/400'],
 false, 600),

('prod-brak-0001-0001-000000000007','Caliper Piston Seal Kit',
 'Complete caliper rebuild kit with piston, dust seal, and retaining clips. Restores original braking performance. Heat-resistant silicone seals.',
 299, 399, 60, 'cat-brake-0001-0001-000000000001', 'FCC',
 ARRAY['Hero Xtreme','Honda CB300R','Bajaj Dominar 400','KTM Duke 200'],
 'BRK-SEAL-CAL-001', 'caliper-piston-seal-kit-prod-brak',
 ARRAY['https://picsum.photos/seed/brksl/400/400'],
 false, 120),

('prod-brak-0001-0001-000000000008','ABS Wheel Speed Sensor',
 'Genuine ABS wheel speed sensor for accurate wheel speed detection. Direct OEM replacement. Weatherproof connector.',
 849, 1099, 30, 'cat-brake-0001-0001-000000000001', 'Bosch',
 ARRAY['Bajaj Pulsar NS200 ABS','TVS Apache RTR 200 4V ABS','Honda CB300R ABS'],
 'BRK-ABS-SEN-001', 'abs-wheel-speed-sensor-prod-brak',
 ARRAY['https://picsum.photos/seed/brkabs/400/400'],
 true, 95);

-- ============================================================
-- ENGINE (10 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-engn-0001-0001-000000000001','Piston Kit 100cc Standard',
 'Complete piston kit with rings, pin, and circlips. Standard bore size. Cast iron rings for excellent oil control. Precision machined for tight tolerances.',
 799, 999, 65, 'cat-engin-0001-0001-000000000002', 'Rico Auto',
 ARRAY['Hero Splendor Plus','Hero HF Deluxe','Honda CD 110 Dream','Bajaj CT 100'],
 'ENG-PST-100-STD', 'piston-kit-100cc-standard-prod-engn',
 ARRAY['https://picsum.photos/seed/engpst1/400/400','https://picsum.photos/seed/engpst1b/400/400'],
 false, 450),

('prod-engn-0001-0001-000000000002','Piston Ring Set 150cc',
 'Three-piece piston ring set (2 compression + 1 oil). Chrome-plated top ring for durability. Reduces oil consumption and improves compression.',
 349, 450, 90, 'cat-engin-0001-0001-000000000002', 'Goetze',
 ARRAY['Bajaj Pulsar 150','Hero Glamour','Honda CB Shine 125','TVS Star City Plus'],
 'ENG-RNG-150-001', 'piston-ring-set-150cc-prod-engn',
 ARRAY['https://picsum.photos/seed/engrng/400/400'],
 false, 180),

('prod-engn-0001-0001-000000000003','Full Engine Gasket Kit',
 'Complete engine rebuild gasket set including head gasket, base gasket, valve cover gasket, and all O-rings. High-temperature multilayer steel construction.',
 549, 699, 55, 'cat-engin-0001-0001-000000000002', 'Victor Reinz',
 ARRAY['Hero Splendor','Honda Activa 125','Bajaj Discover 125','TVS Jupiter'],
 'ENG-GSK-KIT-001', 'full-engine-gasket-kit-prod-engn',
 ARRAY['https://picsum.photos/seed/enggsk/400/400'],
 false, 350),

('prod-engn-0001-0001-000000000004','Cam Chain 100cc',
 'Precision-engineered timing chain for 100cc engines. Wear-resistant bushings for extended life. Correct pitch and link count for direct replacement.',
 399, 520, 70, 'cat-engin-0001-0001-000000000002', 'DID',
 ARRAY['Hero Splendor','Hero HF Deluxe','Honda CD 110','Bajaj CT 100'],
 'ENG-CAM-CHN-100', 'cam-chain-100cc-prod-engn',
 ARRAY['https://picsum.photos/seed/engchn/400/400'],
 false, 220),

('prod-engn-0001-0001-000000000005','Valve Set Intake & Exhaust',
 'OEM-spec intake and exhaust valve set. Premium steel alloy with hardened seating surfaces. Precise stem diameter for proper guide fit.',
 699, 899, 40, 'cat-engin-0001-0001-000000000002', 'Mahle',
 ARRAY['Bajaj Pulsar 150','Bajaj Pulsar 180','Honda Unicorn 160','TVS Apache RTR 160'],
 'ENG-VLV-SET-001', 'valve-set-intake-exhaust-prod-engn',
 ARRAY['https://picsum.photos/seed/engvlv/400/400'],
 false, 280),

('prod-engn-0001-0001-000000000006','Crankshaft Main Bearing Set',
 'Precision ground main bearings for smooth crankshaft operation. Tri-metal construction for superior load capacity. Set of 2.',
 449, 599, 35, 'cat-engin-0001-0001-000000000002', 'SKF',
 ARRAY['Hero Splendor','Honda CB Shine','Bajaj Discover 125','TVS Victor'],
 'ENG-BRG-CRK-001', 'crankshaft-main-bearing-set-prod-engn',
 ARRAY['https://picsum.photos/seed/engbrg/400/400'],
 false, 320),

('prod-engn-0001-0001-000000000007','Connecting Rod Kit',
 'Forged steel connecting rod with big-end bearing and small-end bush. Precision balanced for smooth engine operation. Includes all hardware.',
 1299, 1699, 25, 'cat-engin-0001-0001-000000000002', 'Rico Auto',
 ARRAY['Bajaj Pulsar NS200','KTM Duke 200','Hero Xtreme 200R','TVS Apache RTR 200'],
 'ENG-CON-ROD-001', 'connecting-rod-kit-prod-engn',
 ARRAY['https://picsum.photos/seed/engcrd/400/400','https://picsum.photos/seed/engcrd2/400/400'],
 true, 680),

('prod-engn-0001-0001-000000000008','Cylinder Head Assembly',
 'Fully assembled cylinder head with valves, springs, and cam follower. Ready to install. Pressure tested for leaks.',
 2499, 3199, 15, 'cat-engin-0001-0001-000000000002', 'Hero OEM',
 ARRAY['Hero Splendor Plus','Hero HF Deluxe','Hero Passion Pro'],
 'ENG-CYL-HD-001', 'cylinder-head-assembly-prod-engn',
 ARRAY['https://picsum.photos/seed/engcylhd/400/400','https://picsum.photos/seed/engcylhd2/400/400'],
 false, 2800),

('prod-engn-0001-0001-000000000009','Engine Mount Bolt Set',
 'High-tensile engine mounting bolt set. Grade 8.8 bolts with lock washers. Prevents engine vibration and ensures secure mounting.',
 249, 320, 110, 'cat-engin-0001-0001-000000000002', 'Kamax',
 ARRAY['Universal 100-200cc'],
 'ENG-BLT-MNT-001', 'engine-mount-bolt-set-prod-engn',
 ARRAY['https://picsum.photos/seed/engblt/400/400'],
 false, 180),

('prod-engn-0001-0001-000000000010','Timing Chain Tensioner',
 'Automatic hydraulic timing chain tensioner. Maintains correct chain tension for valve timing accuracy. Direct bolt-on replacement.',
 399, 499, 50, 'cat-engin-0001-0001-000000000002', 'Honda OEM',
 ARRAY['Honda Activa 125','Honda CB Shine','Honda Unicorn 160','Honda CB Hornet 160R'],
 'ENG-TEN-CHN-001', 'timing-chain-tensioner-prod-engn',
 ARRAY['https://picsum.photos/seed/engten/400/400'],
 false, 165);

-- ============================================================
-- OILS & LUBRICANTS (8 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-oils-0001-0001-000000000001','Engine Oil 20W-40 1L',
 'Mineral engine oil 20W-40 for 4-stroke motorcycle engines. API SL rated. Provides superior protection against wear, oxidation, and deposits.',
 299, 380, 200, 'cat-oils0-0001-0001-000000000003', 'Castrol',
 ARRAY['Universal 4-stroke'],
 'OIL-ENG-20W40-1L', 'engine-oil-20w40-1l-prod-oils',
 ARRAY['https://picsum.photos/seed/oileng1/400/400'],
 true, 1050),

('prod-oils-0001-0001-000000000002','Engine Oil 10W-30 1L (Semi-Synthetic)',
 'Semi-synthetic 10W-30 engine oil for modern fuel-injected motorcycles. Excellent cold start protection. JASO MA2 certified for wet clutch compatibility.',
 349, 450, 175, 'cat-oils0-0001-0001-000000000003', 'Motul',
 ARRAY['Universal 4-stroke FI'],
 'OIL-ENG-10W30-1L', 'engine-oil-10w30-1l-prod-oils',
 ARRAY['https://picsum.photos/seed/oileng2/400/400'],
 false, 1050),

('prod-oils-0001-0001-000000000003','Gear Oil EP90 500ml',
 'Extreme pressure gear oil for manual transmission. Provides smooth gear shifts and protection against micropitting.',
 149, 199, 160, 'cat-oils0-0001-0001-000000000003', 'Shell',
 ARRAY['Universal manual transmission'],
 'OIL-GEAR-EP90-500', 'gear-oil-ep90-500ml-prod-oils',
 ARRAY['https://picsum.photos/seed/oilgear/400/400'],
 false, 530),

('prod-oils-0001-0001-000000000004','Fork Oil 10W 500ml',
 'Hydraulic suspension fork oil for smooth damping performance. Anti-foam additives prevent aeration. Maintains viscosity across temperature range.',
 199, 270, 90, 'cat-oils0-0001-0001-000000000003', 'Motul',
 ARRAY['Universal telescopic forks'],
 'OIL-FORK-10W-500', 'fork-oil-10w-500ml-prod-oils',
 ARRAY['https://picsum.photos/seed/oilfork/400/400'],
 false, 530),

('prod-oils-0001-0001-000000000005','Chain Lubricant Spray 250ml',
 'PTFE-enhanced chain lubricant spray. Penetrates deep into chain links. Water-resistant film reduces wear and corrosion. Suitable for O-ring and X-ring chains.',
 249, 320, 130, 'cat-oils0-0001-0001-000000000003', 'WD-40 Specialist',
 ARRAY['Universal'],
 'OIL-CHN-LUB-250', 'chain-lubricant-spray-250ml-prod-oils',
 ARRAY['https://picsum.photos/seed/oilchn/400/400'],
 false, 310),

('prod-oils-0001-0001-000000000006','Brake & Clutch Cleaner 500ml',
 'Fast-drying brake and clutch cleaner. Removes grease, oil, and brake dust without residue. Safe on metal, rubber, and plastic components.',
 199, 260, 110, 'cat-oils0-0001-0001-000000000003', 'Liqui-Moly',
 ARRAY['Universal'],
 'OIL-CLN-BRK-500', 'brake-clutch-cleaner-500ml-prod-oils',
 ARRAY['https://picsum.photos/seed/oilclnr/400/400'],
 false, 520),

('prod-oils-0001-0001-000000000007','WD-40 Multi-Use 400ml',
 'Multi-purpose lubricant and moisture displacer. Penetrates rust, lubricates moving parts, and protects against corrosion. The original WD-40 formula.',
 449, 570, 145, 'cat-oils0-0001-0001-000000000003', 'WD-40',
 ARRAY['Universal'],
 'OIL-WD40-400', 'wd40-multi-use-400ml-prod-oils',
 ARRAY['https://picsum.photos/seed/oilwd40/400/400'],
 false, 430),

('prod-oils-0001-0001-000000000008','Multi-Purpose Grease Tube 100g',
 'Lithium-based multi-purpose grease. For wheel bearings, steering, and chassis lubrication. Excellent water resistance and high load capacity.',
 99, 130, 220, 'cat-oils0-0001-0001-000000000003', 'Fuchs',
 ARRAY['Universal'],
 'OIL-GRS-MP-100', 'multi-purpose-grease-tube-100g-prod-oils',
 ARRAY['https://picsum.photos/seed/oilgrs/400/400'],
 false, 120);

-- ============================================================
-- FILTERS (8 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-filt-0001-0001-000000000001','Air Filter Element 100cc',
 'High-flow cotton gauze air filter element. Filters particles down to 5 microns. Washable and reusable. Increases airflow by 15% vs paper filter.',
 199, 260, 140, 'cat-filtr-0001-0001-000000000004', 'K&N',
 ARRAY['Hero Splendor','Hero HF Deluxe','Honda CD 110','Bajaj CT 100'],
 'FLT-AIR-100-001', 'air-filter-element-100cc-prod-filt',
 ARRAY['https://picsum.photos/seed/fltair1/400/400'],
 false, 95),

('prod-filt-0001-0001-000000000002','Oil Filter Spin-On',
 'Spin-on oil filter with anti-drain-back valve. Traps particles as small as 10 microns. High-pressure relief valve for cold start protection.',
 129, 170, 190, 'cat-filtr-0001-0001-000000000004', 'Bosch',
 ARRAY['Bajaj Pulsar 150','Bajaj Pulsar 180','Bajaj Dominar 400','Honda CB Hornet'],
 'FLT-OIL-SPIN-001', 'oil-filter-spin-on-prod-filt',
 ARRAY['https://picsum.photos/seed/fltoil/400/400'],
 false, 140),

('prod-filt-0001-0001-000000000003','Fuel Filter Inline',
 'Inline fuel filter with 30-micron nylon mesh. Protects carburetor and injectors from fuel contaminants. Universal 6mm/8mm barb fitting.',
 89, 120, 210, 'cat-filtr-0001-0001-000000000004', 'Facet',
 ARRAY['Universal carbureted bikes'],
 'FLT-FUEL-INL-001', 'fuel-filter-inline-prod-filt',
 ARRAY['https://picsum.photos/seed/fltfuel/400/400'],
 false, 45),

('prod-filt-0001-0001-000000000004','Air Filter 150cc Sports',
 'High-performance sports air filter for 150cc bikes. Dual-layer cotton construction. Includes re-oiling kit.',
 349, 450, 75, 'cat-filtr-0001-0001-000000000004', 'K&N',
 ARRAY['Bajaj Pulsar 150','TVS Apache RTR 160','Hero Glamour','Honda CB Shine'],
 'FLT-AIR-150-SPT', 'air-filter-150cc-sports-prod-filt',
 ARRAY['https://picsum.photos/seed/fltair2/400/400'],
 false, 120),

('prod-filt-0001-0001-000000000005','Oil Filter Cartridge 100cc',
 'Paper-element oil filter cartridge for 100cc commuter bikes. OEM-equivalent filtration. Easy install without tools.',
 79, 110, 260, 'cat-filtr-0001-0001-000000000004', 'Purolator',
 ARRAY['Hero Splendor','Hero HF Deluxe','Honda CD 110','TVS Star City'],
 'FLT-OIL-CTG-100', 'oil-filter-cartridge-100cc-prod-filt',
 ARRAY['https://picsum.photos/seed/fltoil2/400/400'],
 false, 80),

('prod-filt-0001-0001-000000000006','Air Filter Activa 125',
 'OEM-spec air filter for Honda Activa 125/6G. Precision-fit foam element. Prevents dust ingestion in Indian road conditions.',
 149, 199, 95, 'cat-filtr-0001-0001-000000000004', 'Honda OEM',
 ARRAY['Honda Activa 125','Honda Activa 6G'],
 'FLT-AIR-ACT125', 'air-filter-activa-125-prod-filt',
 ARRAY['https://picsum.photos/seed/fltact/400/400'],
 false, 85),

('prod-filt-0001-0001-000000000007','Fuel Filter Royal Enfield',
 'In-line fuel filter for Royal Enfield Classic and Bullet. Compatible with BS4 and BS6 models. High flow rate with fine mesh.',
 199, 260, 55, 'cat-filtr-0001-0001-000000000004', 'Royal Enfield OEM',
 ARRAY['Royal Enfield Classic 350','Royal Enfield Bullet 350','Royal Enfield Meteor 350'],
 'FLT-FUEL-RE-001', 'fuel-filter-royal-enfield-prod-filt',
 ARRAY['https://picsum.photos/seed/fltre/400/400'],
 false, 65),

('prod-filt-0001-0001-000000000008','Air Filter Bajaj Dominar 400',
 'Performance air filter for Bajaj Dominar 400/400 UG. Increases air flow while maintaining filtration efficiency.',
 399, 520, 40, 'cat-filtr-0001-0001-000000000004', 'Bajaj OEM',
 ARRAY['Bajaj Dominar 400','Bajaj Dominar 400 UG'],
 'FLT-AIR-DOM400', 'air-filter-bajaj-dominar-400-prod-filt',
 ARRAY['https://picsum.photos/seed/fltdom/400/400'],
 false, 145);

-- ============================================================
-- ELECTRICAL (8 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-elec-0001-0001-000000000001','Headlight Bulb H4 35/35W',
 'H4 halogen headlight bulb 35/35W for Indian two-wheelers. 12V, HS1 base. Bright white light with longer filament life. Set of 1.',
 99, 130, 300, 'cat-elect-0001-0001-000000000005', 'Philips',
 ARRAY['Universal H4 headlight'],
 'ELC-BULB-H4-35W', 'headlight-bulb-h4-35w-prod-elec',
 ARRAY['https://picsum.photos/seed/elcblb/400/400'],
 false, 45),

('prod-elec-0001-0001-000000000002','LED Headlight Conversion Kit',
 'Plug-and-play LED headlight conversion kit. 30W, 3000 lumens. 6000K white light. Fan-cooled, weatherproof. 10x brighter than stock halogen.',
 899, 1299, 60, 'cat-elect-0001-0001-000000000005', 'Osram',
 ARRAY['Hero Splendor','Honda Activa','Bajaj Pulsar 150','TVS Apache'],
 'ELC-LED-HED-001', 'led-headlight-conversion-kit-prod-elec',
 ARRAY['https://picsum.photos/seed/elcled/400/400','https://picsum.photos/seed/elcled2/400/400'],
 true, 280),

('prod-elec-0001-0001-000000000003','Battery 12V 7Ah MF',
 'Maintenance-free sealed lead-acid battery 12V 7Ah. Pre-activated, ready to install. Vibration resistant for Indian roads. 18-month warranty.',
 1099, 1399, 45, 'cat-elect-0001-0001-000000000005', 'Amaron',
 ARRAY['Hero Splendor','Honda Activa 5G','Bajaj Pulsar 150','TVS Jupiter'],
 'ELC-BAT-12V7AH', 'battery-12v-7ah-mf-prod-elec',
 ARRAY['https://picsum.photos/seed/elcbat/400/400'],
 true, 2400),

('prod-elec-0001-0001-000000000004','Spark Plug Iridium',
 'Iridium-tipped spark plug for improved ignition performance. 0.6mm ultra-fine iridium tip. Better fuel efficiency and smoother idle.',
 249, 320, 180, 'cat-elect-0001-0001-000000000005', 'NGK',
 ARRAY['Universal 4-stroke'],
 'ELC-SPK-IRID-001', 'spark-plug-iridium-prod-elec',
 ARRAY['https://picsum.photos/seed/elcspk/400/400'],
 true, 25),

('prod-elec-0001-0001-000000000005','Rectifier Regulator 12V',
 'Solid-state voltage regulator and rectifier unit. Maintains stable 13.5-14.5V charging. Protects battery from overcharging. Universal 3-phase.',
 399, 520, 70, 'cat-elect-0001-0001-000000000005', 'Pricol',
 ARRAY['Universal 12V AC generator'],
 'ELC-REG-RECT-001', 'rectifier-regulator-12v-prod-elec',
 ARRAY['https://picsum.photos/seed/elcrreg/400/400'],
 false, 180),

('prod-elec-0001-0001-000000000006','Wiring Harness Splendor',
 'Complete main wiring harness for Hero Splendor Plus. All connectors pre-fitted. High-temperature insulation. Direct OEM replacement.',
 749, 999, 25, 'cat-elect-0001-0001-000000000005', 'Hero OEM',
 ARRAY['Hero Splendor Plus'],
 'ELC-WRG-SPL-001', 'wiring-harness-splendor-prod-elec',
 ARRAY['https://picsum.photos/seed/elcwrg/400/400'],
 false, 850),

('prod-elec-0001-0001-000000000007','Kill Switch Assembly',
 'Engine kill switch and electric start switch combination unit. Weatherproof housing. Correct fit OEM replacement.',
 199, 260, 100, 'cat-elect-0001-0001-000000000005', 'Pricol',
 ARRAY['Hero Splendor','Honda CB Shine','Bajaj Discover','TVS Star City'],
 'ELC-KILL-SW-001', 'kill-switch-assembly-prod-elec',
 ARRAY['https://picsum.photos/seed/elcksw/400/400'],
 false, 120),

('prod-elec-0001-0001-000000000008','Digital Speedometer',
 'Universal digital speedometer with odometer, trip meter, fuel gauge, and clock. Backlit display. Easy installation. Water-resistant.',
 1299, 1699, 35, 'cat-elect-0001-0001-000000000005', 'Pricol',
 ARRAY['Universal'],
 'ELC-SPD-DIGI-001', 'digital-speedometer-prod-elec',
 ARRAY['https://picsum.photos/seed/elcspdo/400/400','https://picsum.photos/seed/elcspdo2/400/400'],
 false, 310);

-- ============================================================
-- CLUTCH (7 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-clut-0001-0001-000000000001','Clutch Plate Set 100cc',
 'Complete wet clutch plate set (friction + steel) for 100cc bikes. High-friction organic compound. Smooth engagement and long service life.',
 349, 450, 85, 'cat-clutc-0001-0001-000000000006', 'FCC',
 ARRAY['Hero Splendor','Hero HF Deluxe','Honda CD 110','Bajaj CT 100'],
 'CLT-PLT-100-001', 'clutch-plate-set-100cc-prod-clut',
 ARRAY['https://picsum.photos/seed/cltplt1/400/400'],
 false, 420),

('prod-clut-0001-0001-000000000002','Clutch Plate Set 150cc',
 'Heavy-duty clutch plate set for 150cc sport bikes. Sintered friction material for high-performance riding.',
 499, 649, 65, 'cat-clutc-0001-0001-000000000006', 'FCC',
 ARRAY['Bajaj Pulsar 150','TVS Apache RTR 160','Honda CB Shine 125','Hero Glamour'],
 'CLT-PLT-150-001', 'clutch-plate-set-150cc-prod-clut',
 ARRAY['https://picsum.photos/seed/cltplt2/400/400'],
 false, 560),

('prod-clut-0001-0001-000000000003','Clutch Cable',
 'Steel clutch cable with adjustable end fittings. Smooth operation with Teflon-lined inner housing. Correct length for each application.',
 149, 199, 155, 'cat-clutc-0001-0001-000000000006', 'Pricol',
 ARRAY['Hero Splendor','Honda CB Shine','Bajaj Pulsar 150','TVS Apache'],
 'CLT-CBL-001', 'clutch-cable-prod-clut',
 ARRAY['https://picsum.photos/seed/cltcbl/400/400'],
 false, 165),

('prod-clut-0001-0001-000000000004','Clutch Spring Set',
 'Set of 4 clutch pressure springs. Higher spring rate for positive clutch feel. OEM-equivalent specification.',
 199, 260, 100, 'cat-clutc-0001-0001-000000000006', 'Barnett',
 ARRAY['Universal 100-200cc'],
 'CLT-SPR-SET-001', 'clutch-spring-set-prod-clut',
 ARRAY['https://picsum.photos/seed/cltspr/400/400'],
 false, 180),

('prod-clut-0001-0001-000000000005','Clutch Hub Assembly',
 'Clutch hub with bearing and primary gear. Precision splined hub for smooth engagement. Pre-assembled and balanced.',
 899, 1199, 30, 'cat-clutc-0001-0001-000000000006', 'Hero OEM',
 ARRAY['Hero Splendor Plus','Hero Passion Pro','Hero Glamour'],
 'CLT-HUB-001', 'clutch-hub-assembly-prod-clut',
 ARRAY['https://picsum.photos/seed/clthub/400/400'],
 false, 780),

('prod-clut-0001-0001-000000000006','Clutch Lever & Perch Set',
 'Adjustable clutch lever with CNC machined perch. 6-position reach adjustment. Anodized aluminium. Includes mounting hardware.',
 499, 650, 55, 'cat-clutc-0001-0001-000000000006', 'Bikemaster',
 ARRAY['Universal 7/8" handlebar'],
 'CLT-LVR-ADJ-001', 'clutch-lever-perch-set-prod-clut',
 ARRAY['https://picsum.photos/seed/cltlvr/400/400'],
 false, 290),

('prod-clut-0001-0001-000000000007','Clutch Cover Gasket',
 'OEM-spec clutch cover gasket. High-temperature fibre composite. Prevents oil leaks from clutch cover. Reusable with proper installation.',
 99, 130, 140, 'cat-clutc-0001-0001-000000000006', 'Elring',
 ARRAY['Hero Splendor','Hero HF Deluxe','Honda CD 110','Bajaj CT 100'],
 'CLT-GSK-CVR-001', 'clutch-cover-gasket-prod-clut',
 ARRAY['https://picsum.photos/seed/cltgsk/400/400'],
 false, 65);

-- ============================================================
-- SUSPENSION (7 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-susp-0001-0001-000000000001','Front Fork Oil Seals Kit',
 'Set of 2 front fork dust seals and oil seals. NBR rubber compound. Prevents fork oil leaks. Correct inner/outer diameter for each model.',
 249, 320, 90, 'cat-suspe-0001-0001-000000000007', 'Athena',
 ARRAY['Hero Splendor','Honda CB Shine','Bajaj Pulsar 150','TVS Apache RTR 160'],
 'SUS-FORK-SEAL-001', 'front-fork-oil-seals-kit-prod-susp',
 ARRAY['https://picsum.photos/seed/susforkseal/400/400'],
 false, 85),

('prod-susp-0001-0001-000000000002','Rear Shock Absorber Pair',
 'Pair of rear shock absorbers with adjustable spring preload. 5-position adjustment. Progressive spring rate for comfort and performance.',
 1499, 1999, 35, 'cat-suspe-0001-0001-000000000007', 'Gabriel',
 ARRAY['Hero Splendor','Honda CB Shine','Bajaj Discover 125','TVS Star City Plus'],
 'SUS-SHOCK-RR-001', 'rear-shock-absorber-pair-prod-susp',
 ARRAY['https://picsum.photos/seed/susshock/400/400','https://picsum.photos/seed/susshock2/400/400'],
 true, 2800),

('prod-susp-0001-0001-000000000003','Front Fork Assembly',
 'Complete front telescopic fork assembly with springs. Correct travel and oil capacity. Ready to install with all components.',
 2299, 2999, 15, 'cat-suspe-0001-0001-000000000007', 'Hero OEM',
 ARRAY['Hero Splendor Plus','Hero HF Deluxe'],
 'SUS-FORK-ASSY-001', 'front-fork-assembly-prod-susp',
 ARRAY['https://picsum.photos/seed/susfork/400/400'],
 false, 3500),

('prod-susp-0001-0001-000000000004','Fork Spring Set',
 'Set of 2 front fork inner springs. Correct spring rate and free length. Stiffer progressive wind for better handling.',
 349, 450, 55, 'cat-suspe-0001-0001-000000000007', 'Bitubo',
 ARRAY['Bajaj Pulsar 150','Bajaj Pulsar NS200','TVS Apache RTR 160','TVS Apache 200'],
 'SUS-SPRING-FORK-001', 'fork-spring-set-prod-susp',
 ARRAY['https://picsum.photos/seed/susspr/400/400'],
 false, 680),

('prod-susp-0001-0001-000000000005','Steering Head Bearing Kit',
 'Tapered roller steering head bearing kit. Upper and lower bearings with races. Eliminates steering vagueness and play.',
 299, 399, 70, 'cat-suspe-0001-0001-000000000007', 'FAG',
 ARRAY['Universal 100-200cc'],
 'SUS-STEER-BRG-001', 'steering-head-bearing-kit-prod-susp',
 ARRAY['https://picsum.photos/seed/susbrg/400/400'],
 false, 380),

('prod-susp-0001-0001-000000000006','Swingarm Pivot Bearing Kit',
 'Needle roller bearing kit for swingarm pivot. Includes bearings, seals, and spacers. Eliminates swingarm wobble.',
 399, 520, 45, 'cat-suspe-0001-0001-000000000007', 'SKF',
 ARRAY['Bajaj Pulsar 150','Bajaj Pulsar 180','Hero Xtreme 160R','TVS Apache RTR 160'],
 'SUS-SWING-BRG-001', 'swingarm-pivot-bearing-kit-prod-susp',
 ARRAY['https://picsum.photos/seed/susswbrg/400/400'],
 false, 290),

('prod-susp-0001-0001-000000000007','Monoshock Rear Absorber',
 'Monoshock rear suspension unit for street performance. Gas-charged damper. Adjustable preload. Bolt-on fitment.',
 2999, 3999, 20, 'cat-suspe-0001-0001-000000000007', 'Ohlins',
 ARRAY['Bajaj Pulsar NS200','KTM Duke 200','TVS Apache RTR 200 4V','Hero Xtreme 200R'],
 'SUS-MONO-001', 'monoshock-rear-absorber-prod-susp',
 ARRAY['https://picsum.photos/seed/susmono/400/400','https://picsum.photos/seed/susmono2/400/400'],
 false, 3200);

-- ============================================================
-- CHAIN & SPROCKET (7 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-chnsp-0001-0001-000000000001','Chain Sprocket Kit 428',
 'Complete chain and sprocket kit: 428H chain + front 15T + rear 41T sprockets. Heat-treated for durability. Includes master link.',
 899, 1199, 60, 'cat-chain-0001-0001-000000000008', 'DID',
 ARRAY['Hero Splendor','Honda CB Shine','Bajaj Discover 125','TVS Star City'],
 'CHN-KIT-428-001', 'chain-sprocket-kit-428-prod-chnsp',
 ARRAY['https://picsum.photos/seed/chnkit1/400/400','https://picsum.photos/seed/chnkit1b/400/400'],
 true, 1200),

('prod-chnsp-0001-0001-000000000002','O-Ring Chain 520',
 '520 O-ring drive chain. 110 links. Sealed O-rings retain lubricant and exclude contaminants. 3x longer life vs non-O-ring chain.',
 699, 899, 45, 'cat-chain-0001-0001-000000000008', 'DID',
 ARRAY['Bajaj Pulsar 150','Bajaj Pulsar NS200','TVS Apache RTR 160','Honda CB Hornet'],
 'CHN-520-ORING-001', 'o-ring-chain-520-prod-chnsp',
 ARRAY['https://picsum.photos/seed/chnoring/400/400'],
 false, 780),

('prod-chnsp-0001-0001-000000000003','Front Sprocket 15T',
 'Hardened steel front drive sprocket 15 teeth. For 428 chain. Splined center bore. OEM-equivalent quality.',
 199, 260, 110, 'cat-chain-0001-0001-000000000008', 'Sunstar',
 ARRAY['Hero Splendor','Hero HF Deluxe','Honda CD 110','Bajaj CT 100'],
 'CHN-SPR-FRT-15T', 'front-sprocket-15t-prod-chnsp',
 ARRAY['https://picsum.photos/seed/chnsprf/400/400'],
 false, 280),

('prod-chnsp-0001-0001-000000000004','Rear Sprocket 41T',
 'Rear drive sprocket 41 teeth for 428 chain. Aluminium alloy with steel insert. Reduces unsprung weight.',
 349, 449, 80, 'cat-chain-0001-0001-000000000008', 'Sunstar',
 ARRAY['Hero Splendor','Hero HF Deluxe','Honda CB Shine','Bajaj Discover 125'],
 'CHN-SPR-RR-41T', 'rear-sprocket-41t-prod-chnsp',
 ARRAY['https://picsum.photos/seed/chnspr/400/400'],
 false, 380),

('prod-chnsp-0001-0001-000000000005','Chain Tensioner Slider',
 'UHMW polyethylene chain slider for swingarm. Prevents chain wear on frame. Direct replacement.',
 149, 199, 90, 'cat-chain-0001-0001-000000000008', 'Hero OEM',
 ARRAY['Hero Splendor','Hero HF Deluxe','Hero Passion'],
 'CHN-SLIDER-001', 'chain-tensioner-slider-prod-chnsp',
 ARRAY['https://picsum.photos/seed/chnsld/400/400'],
 false, 110),

('prod-chnsp-0001-0001-000000000006','Chain Adjuster Kit',
 'Rear axle chain adjuster bolt and nut kit. Stainless steel construction. Correct pitch for precise adjustment.',
 99, 130, 150, 'cat-chain-0001-0001-000000000008', 'Generic',
 ARRAY['Universal 100-200cc'],
 'CHN-ADJ-KIT-001', 'chain-adjuster-kit-prod-chnsp',
 ARRAY['https://picsum.photos/seed/chnadj/400/400'],
 false, 85),

('prod-chnsp-0001-0001-000000000007','X-Ring Chain Kit 530',
 'Premium 530 X-ring chain and sprocket kit for 200cc+ bikes. 120 links. Patented X-ring reduces friction vs O-ring. Includes split master link.',
 1499, 1999, 25, 'cat-chain-0001-0001-000000000008', 'RK',
 ARRAY['Bajaj Dominar 400','KTM Duke 390','Royal Enfield Classic 350','Bajaj Pulsar RS200'],
 'CHN-530-XRING-001', 'x-ring-chain-kit-530-prod-chnsp',
 ARRAY['https://picsum.photos/seed/chnxrng/400/400'],
 false, 1450);

-- ============================================================
-- BODY PARTS (7 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-body-0001-0001-000000000001','Front Mudguard Hero Splendor',
 'Front mudguard for Hero Splendor Plus. Virgin ABS plastic. UV-stable matte black finish. Correct mounting points. OEM fit.',
 299, 399, 55, 'cat-body0-0001-0001-000000000009', 'Hero OEM',
 ARRAY['Hero Splendor Plus'],
 'BDY-MUD-FRT-SPL', 'front-mudguard-hero-splendor-prod-body',
 ARRAY['https://picsum.photos/seed/bdymud/400/400'],
 false, 580),

('prod-body-0001-0001-000000000002','Side Panel Set Bajaj Pulsar 150',
 'Left + right side panels for Bajaj Pulsar 150. High-quality ABS plastic with original graphics. Easy snap-on installation.',
 549, 699, 35, 'cat-body0-0001-0001-000000000009', 'Bajaj OEM',
 ARRAY['Bajaj Pulsar 150'],
 'BDY-SPN-P150-001', 'side-panel-set-bajaj-pulsar-150-prod-body',
 ARRAY['https://picsum.photos/seed/bdyspn/400/400','https://picsum.photos/seed/bdyspn2/400/400'],
 false, 680),

('prod-body-0001-0001-000000000003','Headlight Visor Honda Activa',
 'Front headlight visor/mask assembly for Honda Activa 5G/6G. Chrome-effect bezel. Includes all fixing clips.',
 399, 520, 45, 'cat-body0-0001-0001-000000000009', 'Honda OEM',
 ARRAY['Honda Activa 5G','Honda Activa 6G'],
 'BDY-HSR-ACT-001', 'headlight-visor-honda-activa-prod-body',
 ARRAY['https://picsum.photos/seed/bdyvisor/400/400'],
 false, 420),

('prod-body-0001-0001-000000000004','Seat Cover Hero Splendor',
 'Replacement seat cover for Hero Splendor. Non-slip textured surface. Weather-resistant leatherette. Pre-cut for easy install.',
 349, 449, 70, 'cat-body0-0001-0001-000000000009', 'Pricol',
 ARRAY['Hero Splendor Plus','Hero Splendor iSmart'],
 'BDY-SEAT-SPL-001', 'seat-cover-hero-splendor-prod-body',
 ARRAY['https://picsum.photos/seed/bdyseat/400/400'],
 false, 380),

('prod-body-0001-0001-000000000005','Rear Saree Guard',
 'Chrome-plated rear saree guard. Universal fit with adjustable mounting brackets. Protects clothing from rear wheel.',
 249, 320, 90, 'cat-body0-0001-0001-000000000009', 'Generic',
 ARRAY['Universal scooters'],
 'BDY-SAREE-GRD-001', 'rear-saree-guard-prod-body',
 ARRAY['https://picsum.photos/seed/bdysaree/400/400'],
 false, 450),

('prod-body-0001-0001-000000000006','Front Fairing Bajaj Pulsar NS200',
 'Front nose cowl for Bajaj Pulsar NS200. ABS plastic with proper flex. Correct attachment points. Available in Matte Black.',
 1299, 1699, 20, 'cat-body0-0001-0001-000000000009', 'Bajaj OEM',
 ARRAY['Bajaj Pulsar NS200'],
 'BDY-FAIR-NS200', 'front-fairing-bajaj-pulsar-ns200-prod-body',
 ARRAY['https://picsum.photos/seed/bdyfair/400/400','https://picsum.photos/seed/bdyfair2/400/400'],
 false, 1200),

('prod-body-0001-0001-000000000007','Rear View Mirror Set',
 'Set of 2 rear-view mirrors. E-mark certified. 360° adjustable. Anti-glare glass. Universal 10mm threaded stem.',
 299, 399, 120, 'cat-body0-0001-0001-000000000009', 'Speedwav',
 ARRAY['Universal 10mm thread'],
 'BDY-MIRROR-SET-001', 'rear-view-mirror-set-prod-body',
 ARRAY['https://picsum.photos/seed/bdymirror/400/400'],
 false, 340);

-- ============================================================
-- ACCESSORIES (7 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-accs-0001-0001-000000000001','Handlebar Grip Set',
 'Anti-vibration rubber handlebar grips. 120mm length, 22mm inner diameter. Waffle texture for firm grip. Lock-on end caps.',
 149, 199, 200, 'cat-acces-0001-0001-000000000010', 'ODI',
 ARRAY['Universal 22mm handlebar'],
 'ACC-GRIP-SET-001', 'handlebar-grip-set-prod-accs',
 ARRAY['https://picsum.photos/seed/accgrip/400/400'],
 false, 180),

('prod-accs-0001-0001-000000000002','Mobile Phone Mount',
 'Universal 360° rotating motorcycle phone mount. Fits phones 55-95mm wide. Anti-vibration gel padding. Handlebar clamp 22-32mm.',
 499, 650, 150, 'cat-acces-0001-0001-000000000010', 'Quad Lock',
 ARRAY['Universal'],
 'ACC-PHMT-001', 'mobile-phone-mount-prod-accs',
 ARRAY['https://picsum.photos/seed/accphmt/400/400'],
 true, 120),

('prod-accs-0001-0001-000000000003','Crash Guard / Engine Guard',
 'Steel tubular crash guard for engine protection. Powder-coated in matte black. Bolt-on fitment using existing engine bolts.',
 1299, 1699, 30, 'cat-acces-0001-0001-000000000010', 'Autofurnish',
 ARRAY['Royal Enfield Classic 350','Royal Enfield Meteor 350','Royal Enfield Thunderbird'],
 'ACC-CRSHGRD-RE-001', 'crash-guard-engine-guard-prod-accs',
 ARRAY['https://picsum.photos/seed/acccrsh/400/400'],
 false, 2800),

('prod-accs-0001-0001-000000000004','USB Charger Handlebar Mount',
 'Dual USB-A motorcycle charger. Weatherproof IP65 rated. 5V/2.1A output. Handlebar clamp mount with on/off switch.',
 349, 450, 90, 'cat-acces-0001-0001-000000000010', 'Tecmate',
 ARRAY['Universal 12V'],
 'ACC-USB-CHG-001', 'usb-charger-handlebar-mount-prod-accs',
 ARRAY['https://picsum.photos/seed/accusb/400/400'],
 false, 110),

('prod-accs-0001-0001-000000000005','Saddle Bag Pair',
 'Pair of PU leather throw-over saddle bags. 10L capacity each. Quick-release buckles. Fits most 100-200cc bikes.',
 799, 1099, 40, 'cat-acces-0001-0001-000000000010', 'Rynox',
 ARRAY['Universal'],
 'ACC-SDBG-PR-001', 'saddle-bag-pair-prod-accs',
 ARRAY['https://picsum.photos/seed/accsdbg/400/400'],
 false, 1200),

('prod-accs-0001-0001-000000000006','Tank Bag Magnetic',
 'Magnetic tank bag with clear phone pocket on top. 3L main compartment. Expandable to 5L. 4 strong magnets.',
 649, 850, 55, 'cat-acces-0001-0001-000000000010', 'Rynox',
 ARRAY['Universal steel tank'],
 'ACC-TNKBG-MAG-001', 'tank-bag-magnetic-prod-accs',
 ARRAY['https://picsum.photos/seed/acctank/400/400'],
 false, 380),

('prod-accs-0001-0001-000000000007','Bike Cover Dust-proof',
 'Heavy-duty polyester bike cover. Water, dust, and UV resistant. Elastic hem for secure fit. Fits bikes up to 220cc.',
 449, 599, 85, 'cat-acces-0001-0001-000000000010', 'Autofit',
 ARRAY['Universal up to 220cc'],
 'ACC-COVER-DUST-001', 'bike-cover-dustproof-prod-accs',
 ARRAY['https://picsum.photos/seed/acccover/400/400'],
 false, 650);

-- ============================================================
-- TYRES (7 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-tyre-0001-0001-000000000001','Front Tyre 2.75-18 Tube Type',
 'Standard front tube-type tyre 2.75-18. Ribbed pattern for straight-line stability. Nylon-6 belt construction.',
 699, 899, 40, 'cat-tyre0-0001-0001-000000000011', 'MRF',
 ARRAY['Hero Splendor','Hero HF Deluxe','Honda CD 110','Bajaj CT 100'],
 'TYR-FRT-275-18', 'front-tyre-275-18-prod-tyre',
 ARRAY['https://picsum.photos/seed/tyrfrt1/400/400'],
 false, 2800),

('prod-tyre-0001-0001-000000000002','Rear Tyre 3.00-18 Tube Type',
 'Standard rear tube-type tyre 3.00-18. Multi-block tread for wet grip. High-mileage compound.',
 849, 1099, 35, 'cat-tyre0-0001-0001-000000000011', 'MRF',
 ARRAY['Hero Splendor','Hero HF Deluxe','Honda CB Shine','Bajaj Discover 125'],
 'TYR-RR-300-18', 'rear-tyre-300-18-prod-tyre',
 ARRAY['https://picsum.photos/seed/tyrrr1/400/400'],
 false, 3500),

('prod-tyre-0001-0001-000000000003','Front Tyre 110/70-17 Tubeless',
 'Tubeless radial front tyre 110/70-17 for sport bikes. Silica compound for improved wet grip. Speed-rated V (240 km/h).',
 1499, 1999, 25, 'cat-tyre0-0001-0001-000000000011', 'CEAT',
 ARRAY['Bajaj Pulsar NS200','KTM Duke 200','TVS Apache RTR 200','Hero Xtreme 200R'],
 'TYR-FRT-11070-17', 'front-tyre-110-70-17-prod-tyre',
 ARRAY['https://picsum.photos/seed/tyrfrt2/400/400'],
 true, 4200),

('prod-tyre-0001-0001-000000000004','Rear Tyre 130/70-17 Tubeless',
 'Rear tubeless tyre 130/70-17. Stiff carcass for sportier handling. Longer mileage tread compound.',
 1799, 2299, 20, 'cat-tyre0-0001-0001-000000000011', 'CEAT',
 ARRAY['Bajaj Pulsar NS200','TVS Apache RTR 200','KTM Duke 200'],
 'TYR-RR-13070-17', 'rear-tyre-130-70-17-prod-tyre',
 ARRAY['https://picsum.photos/seed/tyrrr2/400/400'],
 false, 5800),

('prod-tyre-0001-0001-000000000005','Scooter Front Tyre 90/100-10',
 'Front scooter tyre 90/100-10 tubeless. All-weather compound. City riding optimised tread.',
 649, 849, 50, 'cat-tyre0-0001-0001-000000000011', 'Michelin',
 ARRAY['Honda Activa','TVS Jupiter','Suzuki Access 125','Hero Maestro'],
 'TYR-FRT-90100-10', 'scooter-front-tyre-90-100-10-prod-tyre',
 ARRAY['https://picsum.photos/seed/tyrscf/400/400'],
 false, 2200),

('prod-tyre-0001-0001-000000000006','Scooter Rear Tyre 90/100-10',
 'Rear scooter tyre 90/100-10 tubeless. Wide contact patch for stability. Excellent mileage.',
 749, 999, 45, 'cat-tyre0-0001-0001-000000000011', 'Michelin',
 ARRAY['Honda Activa','TVS Jupiter','Suzuki Access 125','Hero Maestro'],
 'TYR-RR-90100-10', 'scooter-rear-tyre-90-100-10-prod-tyre',
 ARRAY['https://picsum.photos/seed/tyrscr/400/400'],
 false, 2600),

('prod-tyre-0001-0001-000000000007','Inner Tube 3.00-18',
 'Natural rubber inner tube 3.00-18. TR4 valve stem. Heavy-duty 3mm wall thickness. Compatible with tube-type tyres.',
 149, 199, 120, 'cat-tyre0-0001-0001-000000000011', 'Tube-O-Matics',
 ARRAY['Universal 3.00-18 rim'],
 'TYR-TUBE-300-18', 'inner-tube-300-18-prod-tyre',
 ARRAY['https://picsum.photos/seed/tyrtube/400/400'],
 false, 500);

-- ============================================================
-- TRANSMISSION (7 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-trns-0001-0001-000000000001','Gear Shift Lever',
 'Left-side gear shift lever. Cast aluminium with rubber tip. Correct length and spline count. Direct OEM replacement.',
 299, 399, 75, 'cat-trans-0001-0001-000000000012', 'Hero OEM',
 ARRAY['Hero Splendor Plus','Hero HF Deluxe','Hero Passion Pro'],
 'TRN-GEAR-LVR-001', 'gear-shift-lever-prod-trns',
 ARRAY['https://picsum.photos/seed/trngear/400/400'],
 false, 280),

('prod-trns-0001-0001-000000000002','Gear Selector Fork Set',
 'Transmission gear selector fork set (1st-2nd, 3rd-4th). Precision machined steel. Prevents jumping out of gear.',
 549, 720, 30, 'cat-trans-0001-0001-000000000012', 'Rico Auto',
 ARRAY['Hero Splendor','Honda CB Shine','Bajaj Discover 125','TVS Star City'],
 'TRN-SEL-FORK-001', 'gear-selector-fork-set-prod-trns',
 ARRAY['https://picsum.photos/seed/trnfork/400/400'],
 false, 350),

('prod-trns-0001-0001-000000000003','Kick Starter Assembly',
 'Complete kick start assembly with spring, ratchet, and shaft. Smooth kick action. OEM-quality materials.',
 399, 520, 50, 'cat-trans-0001-0001-000000000012', 'Hero OEM',
 ARRAY['Hero Splendor','Hero HF Deluxe','Hero Passion','Honda CD 110'],
 'TRN-KICK-ASSY-001', 'kick-starter-assembly-prod-trns',
 ARRAY['https://picsum.photos/seed/trnkick/400/400'],
 false, 520),

('prod-trns-0001-0001-000000000004','Transmission Gear Set 4-Speed',
 '4-speed transmission gear set with lay shaft and main shaft gears. Hardened and ground. Reduces gear noise.',
 1899, 2499, 15, 'cat-trans-0001-0001-000000000012', 'Rico Auto',
 ARRAY['Hero Splendor Plus','Honda CD 110 Dream'],
 'TRN-GEAR-SET-4SP', 'transmission-gear-set-4-speed-prod-trns',
 ARRAY['https://picsum.photos/seed/trngs4sp/400/400'],
 false, 1800),

('prod-trns-0001-0001-000000000005','Gear Change Drum',
 'Precision cast gear change drum for smooth gear selection. All detent positions correctly indexed.',
 499, 650, 35, 'cat-trans-0001-0001-000000000012', 'Hero OEM',
 ARRAY['Hero Splendor','Hero HF Deluxe','Hero Passion'],
 'TRN-DRUM-001', 'gear-change-drum-prod-trns',
 ARRAY['https://picsum.photos/seed/trndrum/400/400'],
 false, 420),

('prod-trns-0001-0001-000000000006','Gearbox Bearing Set',
 'Complete gearbox bearing and needle roller set. SKF bearings. Eliminates transmission bearing noise.',
 599, 780, 40, 'cat-trans-0001-0001-000000000012', 'SKF',
 ARRAY['Hero Splendor','Honda CB Shine','Bajaj Discover','TVS Star City'],
 'TRN-BRG-SET-001', 'gearbox-bearing-set-prod-trns',
 ARRAY['https://picsum.photos/seed/trnbrg/400/400'],
 false, 480),

('prod-trns-0001-0001-000000000007','Gearbox Oil Seal Set',
 'Complete output shaft and input shaft oil seal kit. NBR rubber. Prevents gearbox oil leaks. 5-piece set.',
 149, 199, 100, 'cat-trans-0001-0001-000000000012', 'Elring',
 ARRAY['Universal 100-125cc'],
 'TRN-SEAL-SET-001', 'gearbox-oil-seal-set-prod-trns',
 ARRAY['https://picsum.photos/seed/trnsl/400/400'],
 false, 95);

-- ============================================================
-- FUEL SYSTEM (7 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-fuel-0001-0001-000000000001','Carburetor 100cc Complete',
 'Replacement carburetor for 100cc bikes. Correct jet sizes pre-set. Includes all gaskets and O-rings. Plug-and-play.',
 699, 899, 40, 'cat-fuels-0001-0001-000000000013', 'Mikuni',
 ARRAY['Hero Splendor','Hero HF Deluxe','Honda CD 110','Bajaj CT 100'],
 'FUEL-CARB-100-001', 'carburetor-100cc-complete-prod-fuel',
 ARRAY['https://picsum.photos/seed/fuelcarb/400/400','https://picsum.photos/seed/fuelcarb2/400/400'],
 false, 580),

('prod-fuel-0001-0001-000000000002','Fuel Pump Assembly',
 'Electric fuel pump for fuel-injected bikes. 3.5 bar pressure. Includes strainer filter. Meets OEM flow rate spec.',
 899, 1199, 30, 'cat-fuels-0001-0001-000000000013', 'Bosch',
 ARRAY['Honda Activa 125','Bajaj Pulsar 150 FI','TVS Apache RTR 160 FI','Hero Glamour FI'],
 'FUEL-PUMP-EFI-001', 'fuel-pump-assembly-prod-fuel',
 ARRAY['https://picsum.photos/seed/fuelpump/400/400'],
 false, 380),

('prod-fuel-0001-0001-000000000003','Fuel Injector 150cc',
 'OEM-spec fuel injector for 150cc FI bikes. 7-hole nozzle for fine atomization. Cleaned and flow-tested. Direct replacement.',
 1299, 1699, 20, 'cat-fuels-0001-0001-000000000013', 'Bosch',
 ARRAY['Bajaj Pulsar 150 FI','Hero Glamour FI','Honda CB Shine SP','TVS Apache RTR 160 FI'],
 'FUEL-INJ-150-001', 'fuel-injector-150cc-prod-fuel',
 ARRAY['https://picsum.photos/seed/fuelinj/400/400'],
 false, 55),

('prod-fuel-0001-0001-000000000004','Petcock Fuel Tap',
 'OEM-style fuel tap/petcock with reserve position. Inline filter screen. For all carburetted bikes with gravity-fed fuel.',
 199, 260, 95, 'cat-fuels-0001-0001-000000000013', 'Generic',
 ARRAY['Hero Splendor','Honda CB Shine','Bajaj Discover','TVS Star City'],
 'FUEL-TAP-001', 'petcock-fuel-tap-prod-fuel',
 ARRAY['https://picsum.photos/seed/fueltap/400/400'],
 false, 120),

('prod-fuel-0001-0001-000000000005','Carburetor Rebuild Kit',
 'Complete carburetor rebuild kit with jets, needle, float, O-rings, and gaskets. Restores factory fuel metering. For 100-125cc carbs.',
 249, 320, 80, 'cat-fuels-0001-0001-000000000013', 'Generic',
 ARRAY['Hero Splendor','Hero HF Deluxe','Honda CD 110','Bajaj CT 100'],
 'FUEL-CARB-KIT-001', 'carburetor-rebuild-kit-prod-fuel',
 ARRAY['https://picsum.photos/seed/fuelkit/400/400'],
 false, 85),

('prod-fuel-0001-0001-000000000006','Throttle Body Cleaner 250ml',
 'Spray throttle body cleaner for FI bikes. Removes gum, varnish, and carbon deposits. Safe on sensors and O2 sensors.',
 299, 390, 100, 'cat-fuels-0001-0001-000000000013', 'Liqui-Moly',
 ARRAY['Universal FI bikes'],
 'FUEL-TB-CLN-250', 'throttle-body-cleaner-250ml-prod-fuel',
 ARRAY['https://picsum.photos/seed/fueltbcln/400/400'],
 false, 270),

('prod-fuel-0001-0001-000000000007','Fuel Tank Sealer 250ml',
 'Two-part epoxy fuel tank sealer. Repairs pinholes and rust inside tank. Petrol and ethanol-fuel resistant. Covers up to 15L tank.',
 499, 650, 30, 'cat-fuels-0001-0001-000000000013', 'POR-15',
 ARRAY['Universal'],
 'FUEL-TNK-SLR-250', 'fuel-tank-sealer-250ml-prod-fuel',
 ARRAY['https://picsum.photos/seed/fueltsl/400/400'],
 false, 310);

-- ============================================================
-- EXHAUST (7 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-exhu-0001-0001-000000000001','Exhaust Silencer Hero Splendor',
 'OEM-style exhaust muffler for Hero Splendor Plus. Stainless steel internals. Chrome-plated outer shell. BS6 compliant.',
 1099, 1399, 30, 'cat-exhau-0001-0001-000000000014', 'Hero OEM',
 ARRAY['Hero Splendor Plus','Hero Splendor iSmart'],
 'EXH-SIL-SPL-001', 'exhaust-silencer-hero-splendor-prod-exhu',
 ARRAY['https://picsum.photos/seed/exhsil1/400/400'],
 false, 2200),

('prod-exhu-0001-0001-000000000002','Performance Exhaust Apache RTR 160',
 'Free-flow performance exhaust for TVS Apache RTR 160/180. Mandrel-bent stainless header. Increases power by 2-3 BHP.',
 3499, 4499, 15, 'cat-exhau-0001-0001-000000000014', 'Mivv',
 ARRAY['TVS Apache RTR 160','TVS Apache RTR 180'],
 'EXH-PERF-APR160', 'performance-exhaust-apache-rtr-160-prod-exhu',
 ARRAY['https://picsum.photos/seed/exhperf/400/400','https://picsum.photos/seed/exhperf2/400/400'],
 true, 1800),

('prod-exhu-0001-0001-000000000003','Exhaust Header Pipe 100cc',
 'Stainless steel exhaust header downpipe for 100cc bikes. Equal-length bends. Reduces backpressure.',
 399, 520, 45, 'cat-exhau-0001-0001-000000000014', 'Generic',
 ARRAY['Hero Splendor','Honda CD 110','Bajaj CT 100'],
 'EXH-HDR-100-001', 'exhaust-header-pipe-100cc-prod-exhu',
 ARRAY['https://picsum.photos/seed/exhhdr/400/400'],
 false, 1100),

('prod-exhu-0001-0001-000000000004','Exhaust Gasket Set',
 'Header and mid-pipe exhaust gasket set. Corrugated multilayer construction. Handles temperatures up to 900°C.',
 99, 130, 180, 'cat-exhau-0001-0001-000000000014', 'Elring',
 ARRAY['Universal 100-200cc'],
 'EXH-GSK-SET-001', 'exhaust-gasket-set-prod-exhu',
 ARRAY['https://picsum.photos/seed/exhgsk/400/400'],
 false, 65),

('prod-exhu-0001-0001-000000000005','O2 Lambda Sensor',
 'Wideband oxygen sensor for BS6 fuel-injected bikes. NTK element. Correct connector for Indian OEM fitment.',
 799, 1050, 25, 'cat-exhau-0001-0001-000000000014', 'NGK',
 ARRAY['Honda Activa 6G','Hero Splendor Plus BS6','Bajaj Pulsar 150 BS6'],
 'EXH-O2-SEN-001', 'o2-lambda-sensor-prod-exhu',
 ARRAY['https://picsum.photos/seed/exho2/400/400'],
 false, 110),

('prod-exhu-0001-0001-000000000006','Heat Shield Exhaust',
 'Stainless steel exhaust heat shield with mounting brackets. Protects rider from heat. Universal 30-50mm pipe diameter.',
 249, 320, 80, 'cat-exhau-0001-0001-000000000014', 'Generic',
 ARRAY['Universal'],
 'EXH-HEAT-SLD-001', 'heat-shield-exhaust-prod-exhu',
 ARRAY['https://picsum.photos/seed/exhshld/400/400'],
 false, 280),

('prod-exhu-0001-0001-000000000007','Muffler Mounting Rubber',
 'Set of 2 exhaust muffler mounting rubbers. Vibration-isolating. High-temperature silicone compound. Universal M8 bolt.',
 79, 110, 220, 'cat-exhau-0001-0001-000000000014', 'Generic',
 ARRAY['Universal'],
 'EXH-MNT-RBR-001', 'muffler-mounting-rubber-prod-exhu',
 ARRAY['https://picsum.photos/seed/exhmnt/400/400'],
 false, 85);

-- ============================================================
-- COOLING (7 products)
-- ============================================================
INSERT INTO products (id, name, description, price, mrp, stock_quantity, category_id, brand, compatible_models, sku, slug, images, is_featured, weight_grams) VALUES
('prod-cool-0001-0001-000000000001','Radiator Assembly',
 'Aluminium core radiator for liquid-cooled bikes. OEM-equivalent core density. Pressure-tested at 1.5 bar.',
 2999, 3999, 15, 'cat-cooli-0001-0001-000000000015', 'Denso',
 ARRAY['KTM Duke 200','KTM Duke 390','Bajaj Dominar 400','BMW G310R'],
 'COL-RAD-001', 'radiator-assembly-prod-cool',
 ARRAY['https://picsum.photos/seed/colrad/400/400','https://picsum.photos/seed/colrad2/400/400'],
 false, 3200),

('prod-cool-0001-0001-000000000002','Coolant 1L Concentrate',
 'OAT-type long-life coolant concentrate. Mixes 1:1 with water. Protects to -30°C. Anti-corrosion additives safe for aluminium engines.',
 299, 390, 110, 'cat-cooli-0001-0001-000000000015', 'Motul',
 ARRAY['Universal liquid-cooled'],
 'COL-COOL-1L', 'coolant-1l-concentrate-prod-cool',
 ARRAY['https://picsum.photos/seed/colclnt/400/400'],
 false, 1150),

('prod-cool-0001-0001-000000000003','Water Pump Seal Kit',
 'Water pump mechanical seal and O-ring kit. Prevents coolant leaks. NBR/carbon seal combination.',
 349, 449, 35, 'cat-cooli-0001-0001-000000000015', 'Athena',
 ARRAY['KTM Duke 200','KTM Duke 390','Bajaj Dominar 400','Honda CB300R'],
 'COL-WP-SEAL-001', 'water-pump-seal-kit-prod-cool',
 ARRAY['https://picsum.photos/seed/colwpsl/400/400'],
 false, 65),

('prod-cool-0001-0001-000000000004','Thermostat Assembly',
 'Wax-element thermostat rated at 82°C. Opens fully at 97°C for correct operating temperature. Direct bolt-in.',
 399, 520, 30, 'cat-cooli-0001-0001-000000000015', 'Mahle',
 ARRAY['KTM Duke 200','Bajaj Dominar 400','Royal Enfield Himalayan','Honda CB300R'],
 'COL-THERM-001', 'thermostat-assembly-prod-cool',
 ARRAY['https://picsum.photos/seed/coltherm/400/400'],
 false, 95),

('prod-cool-0001-0001-000000000005','Radiator Cap 1.1 Bar',
 'Spring-loaded radiator/reservoir cap. 1.1 bar pressure rating. Replacement for degraded OEM cap.',
 149, 199, 75, 'cat-cooli-0001-0001-000000000015', 'Tridon',
 ARRAY['Universal liquid-cooled 1.1 bar'],
 'COL-RAD-CAP-001', 'radiator-cap-11-bar-prod-cool',
 ARRAY['https://picsum.photos/seed/colcap/400/400'],
 false, 55),

('prod-cool-0001-0001-000000000006','Coolant Hose Kit',
 'Complete upper and lower coolant hose set with clamps. High-temperature EPDM rubber. Straight and formed sections.',
 499, 650, 30, 'cat-cooli-0001-0001-000000000015', 'Dayco',
 ARRAY['KTM Duke 390','Bajaj Dominar 400','Honda CB300R'],
 'COL-HOSE-KIT-001', 'coolant-hose-kit-prod-cool',
 ARRAY['https://picsum.photos/seed/colhose/400/400'],
 false, 380),

('prod-cool-0001-0001-000000000007','Radiator Fan Motor',
 'Electric radiator cooling fan motor for liquid-cooled scooters. 12V DC, 5W. Thermostat-controlled.',
 699, 899, 25, 'cat-cooli-0001-0001-000000000015', 'Denso',
 ARRAY['Honda Activa 6G liquid-cooled','TVS NTorq 125 Race Edition'],
 'COL-FAN-MOT-001', 'radiator-fan-motor-prod-cool',
 ARRAY['https://picsum.photos/seed/colfan/400/400'],
 false, 420);

-- Mark some products as featured
UPDATE products SET is_featured = TRUE WHERE sku IN (
  'BRK-DISC-FRT-001','ELC-BAT-12V7AH','ELC-SPK-IRID-001','ELC-LED-HED-001',
  'OIL-ENG-20W40-1L','CHN-KIT-428-001','SUS-SHOCK-RR-001','ENG-CON-ROD-001'
);
