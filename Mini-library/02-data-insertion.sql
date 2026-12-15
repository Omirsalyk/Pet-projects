-- ==========================================
-- 1. POPULATE READERS (14 rows)
-- ==========================================
INSERT INTO readers (badge_of_reader, name_of_reader, registered_at) VALUES
('BDG-101', 'Arthur Pendelton',        '2025-09-01 09:15:00'),
('bdg-102', '  clara oswald  ',        '2025-09-03 14:20:00'), -- Dirty: lowercase badge + extra spaces
('BDG-103', 'GERALT OF RIVIA',         '2025-09-10 18:45:00'), -- Dirty: ALL CAPS name
('104',     'Diana Prince',            '2025-10-01 11:00:00'), -- Dirty: missing 'BDG-' prefix
('BDG-105 ', ' Bilbo   Baggins',       '2025-10-12 10:30:00'), -- Dirty: trailing space in badge + double space in name
('BDG-106', 'Rudeus Greyrat',          '2025-11-05 16:00:00'),
('BDG-107', 'Arthur Pendelton',        '2025-11-20 12:10:00'), -- Dirty: duplicate reader with a second badge
('BDG-108', 'test_user_99',            '2025-12-01 00:01:00'), -- Dirty: QA test account left in DB
('BDG-109', 'Aruzhan Kassymova',       '2026-01-15 13:40:00'),
('BDG-110', 'Viktor Frankenstein',     '2026-02-10 23:55:00'),
('BDG-111', 'N/A',                     '2026-03-04 08:00:00'), -- Dirty: placeholder string instead of name
('BDG-112', 'Lelouch Lamperouge',      '2026-08-19 15:25:00'), -- Will have a borrow BEFORE registration date
('BDG-113', 'Frieren',                 '2029-05-01 10:00:00'), -- Dirty: future registration date
('BDG-114', 'Silent Sam',              '2026-04-10 17:00:00'); -- Edge case: registered, 0 borrows

-- ==========================================
-- 2. POPULATE BOOKS (12 rows)
-- ==========================================
INSERT INTO books (book_name, total_quantity) VALUES
('The Hobbit',                   3), -- id_book = 1
('  the hobbit (illustrated)  ', 1), -- id_book = 2 (Dirty: messy spacing/casing duplicate)
('Dune',                         2), -- id_book = 3
('1984',                         2), -- id_book = 4
('Crime and Punishment',         1), -- id_book = 5 (Will be double-booked -> negative availability)
('The Witcher: The Last Wish',   2), -- id_book = 6
('Thinking, Fast and Slow',      2), -- id_book = 7
('Clean Code',                   1), -- id_book = 8
('Norwegian Wood',               2), -- id_book = 9
('UNKNOWN_TITLE_???',            0), -- id_book = 10 (Dirty: corrupt catalog row with 0 stock)
('The Art of Strategy',          1), -- id_book = 11
('Foundation',                   2); -- id_book = 12 (Edge case: never borrowed)

-- ==========================================
-- 3. POPULATE BOOK_LOGS (26 rows)
-- ==========================================
INSERT INTO book_logs (id_book, badge_of_reader, given_at, accepted_at) VALUES
-- Normal completed loans (healthy baseline)
(1, 'BDG-101',  '2025-09-05 10:00:00', '2025-09-19 16:30:00'),
(3, 'bdg-102',  '2025-09-12 12:15:00', '2025-10-02 11:00:00'),
(6, 'BDG-103',  '2025-09-15 19:00:00', '2025-09-28 14:20:00'),
(4, '104',      '2025-10-05 09:45:00', '2025-10-20 17:10:00'),
(1, 'BDG-105 ', '2025-10-15 11:20:00', '2025-11-01 13:05:00'),
(7, 'BDG-106',  '2025-11-10 15:00:00', '2025-12-05 18:40:00'),
(8, 'BDG-109',  '2026-01-20 10:10:00', '2026-02-03 12:00:00'),
(9, 'BDG-110',  '2026-02-12 22:30:00', '2026-02-27 21:15:00'),
(11,'BDG-101',  '2026-03-01 14:00:00', '2026-03-18 09:30:00'),
(1, 'BDG-109',  '2026-04-02 16:45:00', '2026-04-16 15:20:00'),
(6, 'BDG-106',  '2026-05-11 13:10:00', '2026-05-29 17:50:00'),
(3, '104',      '2026-06-14 10:25:00', '2026-07-01 11:40:00'),
(2, 'BDG-105 ', '2026-07-10 09:00:00', '2026-07-24 16:00:00'),
(8, 'BDG-103',  '2026-08-03 18:20:00', '2026-08-21 19:00:00'),

-- Dirty Anomaly 1: Zombie open loan from 2023 (never returned)
(4, 'BDG-101',  '2023-04-12 11:30:00', NULL),

-- Dirty Anomaly 2: Borrowed BEFORE reader's registered_at (2026-08-19)
(11,'BDG-112',  '2026-06-01 12:00:00', '2026-06-15 14:00:00'),

-- Dirty Anomaly 3: Accidental 15-second scan (not a real read)
(7, 'bdg-102',  '2026-10-05 14:10:00', '2026-10-05 14:10:15'),

-- Dirty Anomaly 4: Double-booked single copy (total_quantity = 1, 2 active loans -> -1 available)
(5, 'BDG-103',  '2026-11-01 10:00:00', NULL),
(5, 'BDG-106',  '2026-11-03 15:30:00', NULL),

-- Dirty Anomaly 5: Exact duplicate double-scan at the same second
(9, 'BDG-109',  '2026-11-12 11:05:00', '2026-11-25 16:10:00'),
(9, 'BDG-109',  '2026-11-12 11:05:00', '2026-11-25 16:10:00'),

-- Dirty Anomaly 6: Impossible future return year (2027)
(3, 'BDG-110',  '2026-12-01 17:00:00', '2027-03-15 12:00:00'),

-- Dirty Anomaly 7: Test & N/A accounts polluting metrics
(1, 'BDG-108',  '2026-12-02 01:00:00', '2026-12-02 01:05:00'),
(4, 'BDG-111',  '2026-12-05 09:20:00', NULL),

-- Current active loans (December 2026)
(6, 'BDG-107',  '2026-12-10 14:15:00', NULL),
(7, 'BDG-112',  '2026-12-12 16:40:00', NULL);
