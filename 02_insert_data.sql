-- Insert sample data into Disaster table
INSERT INTO Disaster (name, type, severity_level, start_date, end_date, status)
VALUES
('Kahramanmaras Earthquake', 'Earthquake', 5, '2023-02-06', '2023-03-06', 'Resolved'),
('Izmir Wildfire', 'Fire', 3, '2024-07-15', NULL, 'Contained'),
('Black Sea Flood', 'Flood', 4, '2025-09-01', NULL, 'Active'),
('Van Earthquake', 'Earthquake', 4, '2011-10-23', '2011-11-15', 'Resolved'),
('Antalya Forest Fire', 'Fire', 4, '2021-07-28', '2021-08-12', 'Resolved'),
('Trabzon Landslide', 'Other', 3, '2023-08-05', '2023-08-10', 'Resolved'),
('Marmara Sea Oil Spill', 'Other', 3, '2024-05-12', NULL, 'Contained'),
('Ankara Flood', 'Flood', 3, '2025-06-18', NULL, 'Active'),
('Erzurum Avalanche', 'Other', 4, '2022-02-14', '2022-02-20', 'Resolved'),
('Çanakkale Drought Crisis', 'Other', 2, '2024-08-01', NULL, 'Active');



INSERT INTO Location (city, district, region, population_affected, risk_zone)
VALUES
('Hatay', 'Antakya', 'Mediterranean', 250000, 'High'),
('Kahramanmaraş', 'Dulkadiroğlu', 'Mediterranean', 180000, 'High'),
('İzmir', 'Bornova', 'Aegean', 95000, 'Medium'),
('Trabzon', 'Ortahisar', 'Black Sea', 42000, 'Medium'),
('Ankara', 'Çankaya', 'Central Anatolia', 15000, 'Low'),
('Van', 'İpekyolu', 'Eastern Anatolia', 110000, 'High'),
('Antalya', 'Muratpaşa', 'Mediterranean', 67000, 'Medium'),
('İstanbul', 'Kadıköy', NULL, 8500, 'Low'),
('Erzurum', 'Yakutiye', 'Eastern Anatolia', 28000, 'Medium'),
('Muğla', 'Bodrum', 'Aegean', 35000, 'Low');



INSERT INTO Disaster_Location (disaster_id, location_id, impact_description, reported_date)
VALUES
(1, 1, 'Severe building collapses in the city center', '2023-02-07'),
(1, 2, 'Widespread destruction in residential areas', '2023-02-07'),
(2, 3, 'Large forest areas burned, mass evacuations required', '2024-07-16'),
(3, 4, 'Heavy rainfall caused flooding in low-lying districts', '2025-09-02'),
(4, 6, 'Major structural damage and casualties reported', '2011-10-24'),
(5, 7, 'Significant forest loss and poor air quality', '2021-07-29'),
(6, 4, 'Road blockages and isolated villages due to landslide', '2023-08-06'),
(7, 8, 'Coastal pollution and temporary fishing ban', '2024-05-13'),
(8, 5, 'Urban flooding disrupted transportation networks', '2025-06-19'),
(9, 9, 'Avalanche buried roads and damaged infrastructure', '2022-02-15'),
(10, 10, 'Prolonged dry conditions severely affected agriculture', '2024-08-05');




INSERT INTO Shelter (location_id, shelter_name, address, max_capacity, current_occupancy, status)
VALUES
(1, 'Antakya Sports Hall', 'Cumhuriyet Cd. No:12, Antakya', 800, 650, 'Open'),
(1, 'Hatay Atatürk Park Tent City', 'Atatürk Parkı İçi, Antakya', 1200, 1200, 'Full'),
(2, 'Kahramanmaraş Fuar Alanı Shelter', 'İstasyon Mh. Fuar Cd. No:4, Dulkadiroğlu', 1500, 1100, 'Open'),
(3, 'İzmir Bornova Gymnasium', 'Ege Üniversitesi Kampüsü, Bornova', 600, 45, 'Open'),
(4, 'Trabzon Beşirli Sports Complex', 'Sahil Yolu Cd. Beşirli, Ortahisar', 500, 280, 'Open'),
(6, 'Van İpekyolu Public Shelter', 'Sıhke Cd. No:88, İpekyolu', 750, 0, 'Closed'),
(8, 'Kadıköy Community Center', 'Caferağa Mh. Moda Cd. No:45, Kadıköy', 400, 310, 'Open'),
(10, 'Bodrum Youth & Sports Center', 'Çarşı Mh. Atatürk Cd. No:22, Bodrum', 350, 150, 'Open');




INSERT INTO Response_Team (disaster_id, team_name, specialization, member_count, contact_phone, deployment_status)
VALUES
(1, 'AFAD Search Team Alpha', 'Search & Rescue', 25, '+90-312-555-0101', 'Returning'),
(3, 'Karadeniz Arama Kurtarma Ekibi', 'Search & Rescue', 30, '+90-462-555-0102', 'Deployed'),
(8, 'Başkent Acil Tıbbi Müdahale', 'Medical', 18, '+90-312-555-0103', 'Deployed'),
(7, 'Marmara Lojistik ve Destek Timi', 'Logistics', 22, '+90-216-555-0104', 'Deployed'),
(2, 'Ege Orman Yangın Müdahale Ekibi', 'Firefighting', 28, '+90-252-555-0105', 'Deployed'),
(5, 'Akdeniz Kurtarma ve Tahliye Timi', 'Search & Rescue', 24, '+90-326-555-0106', 'Returning'),
(1, 'Güney Sahra Sağlık Birliği', 'Medical', 19, '+90-242-555-0107', 'Returning'),
(9, 'Doğu İtfaiye ve Teknik Destek Ekibi', 'Firefighting', 26, '+90-442-555-0108', 'Returning'),
(4, 'Van Deprem Arama Kurtarma Birliği', 'Search & Rescue', 27, '+90-432-555-0111', 'Returning'),
(6, 'Trabzon Heyelan Müdahale ve Lojistik Timi', 'Logistics', 21, '+90-462-555-0112', 'Returning'),
(10, 'Çanakkale Su Tedarik ve Destek Timi', 'Logistics', 17, '+90-286-555-0113', 'Deployed'),
(NULL, 'Anadolu Sağlık Destek Birliği', 'Medical', 16, '+90-312-555-0109', 'Standby'),
(NULL, 'Doğu Lojistik ve İkmal Ekibi', 'Logistics', 20, '+90-442-555-0110', 'Standby');




INSERT INTO Victim (shelter_id, first_name, last_name, national_id, date_of_birth, gender, medical_status, check_in_date)
VALUES
(1, 'Ahmet', 'Yılmaz', '10000000001', '1985-03-12', 'Male', 'Safe', '2023-02-07'),
(1, 'Rojin', 'Kaya', '10000000002', '1992-07-24', 'Female', 'Injured', '2023-02-07'),
(1, 'Hasan', 'Çetin', '10000000003', '1958-01-30', 'Male', 'Safe', '2023-02-08'),
(2, 'Fatma', 'Aksoy', '10000000004', '1975-05-17', 'Female', 'Safe', '2023-02-10'),
(2, 'Aras', 'Bulut', '10000000005', '2010-09-02', 'Male', 'Safe', '2023-02-10'),
(2, 'Zehra', 'Korkmaz', '10000000006', '2018-04-21', 'Female', 'Injured', '2023-02-11'),
(3, 'Mehmet', 'Demir', '10000000007', '1978-11-05', 'Male', 'Safe', '2023-02-08'),
(3, 'Hatice', 'Güneş', '10000000008', '1963-08-14', 'Female', 'Injured', '2023-02-09'),
(4, 'Zeynep', 'Çelik', '10000000009', '2001-01-19', 'Female', 'Safe', '2024-07-16'),
(4, 'Emre', 'Şahin', '10000000010', '1995-04-22', 'Male', 'Injured', '2024-07-16'),
(4, 'Serap', 'Kılıç', '10000000011', '1999-05-18', 'Female', 'Safe', '2024-07-17'),
(5, 'Murat', 'Erdem', '10000000012', '1980-02-09', 'Male', 'Safe', '2023-08-06'),
(5, 'Semanur', 'Doğan', '10000000013', '1951-12-25', 'Female', 'Safe', '2025-09-02'),
(5, 'Oğuz', 'Taş', '10000000014', '2007-06-11', 'Male', 'Safe', '2025-09-03'),
(7, 'Can', 'Arslan', '10000000015', '1990-06-30', 'Male', 'Safe', '2024-05-13'),
(7, 'Selin', 'Koç', '10000000016', '1988-09-14', 'Female', 'Safe', '2024-05-14'),
(8, 'Burcu', 'Bahçe', '10000000017', '1993-10-03', 'Female', 'Safe', '2024-08-05'),
(8, 'Kemal', 'Soydere', '10000000018', '1969-03-27', 'Male', 'Injured', '2024-08-06'),
(NULL, 'Ayşe', 'Yıldız', '10000000019', '1970-12-11', 'Female', 'Hospitalized', NULL),
(NULL, 'Merve', 'Öztürk', '10000000020', '1983-08-03', 'Female', 'Hospitalized', NULL),
(NULL, 'Burak', 'Aydın', '10000000021', '2004-02-28', 'Male', 'Missing', NULL),
(NULL, 'Kaan', 'Polat', '10000000022', '1981-10-09', 'Male', 'Missing', NULL);





INSERT INTO Resource (resource_name, category, unit, total_stock)
VALUES
('Bottled Water 0.5L', 'Water', 'Boxes', 5000),
('Bottled Water 5L', 'Water', 'Units', 2500),
('Water Purification Tablets', 'Water', 'Boxes', 800),
('Canned Beans', 'Food', 'Boxes', 1800),
('Canned Tuna', 'Food', 'Boxes', 1200),
('Rice 5kg Pack', 'Food', 'Units', 3200),
('Baby Formula', 'Food', 'Boxes', 450),
('Dry Biscuits', 'Food', 'Boxes', 2600),
('First Aid Kit', 'Medical', 'Kits', 900),
('Bandage Roll', 'Medical', 'Boxes', 1500),
('Pain Relief Tablets', 'Medical', 'Boxes', 700),
('Insulin Pens', 'Medical', 'Units', 120),
('Emergency Tent 4-Person', 'Equipment', 'Units', 600),
('Sleeping Bag', 'Equipment', 'Units', 1400),
('Portable Generator', 'Equipment', 'Units', 45),
('Flashlight', 'Equipment', 'Units', 1100),
('Folding Bed', 'Equipment', 'Units', 750),
('Winter Coat', 'Clothing', 'Units', 2200),
('Wool Blanket', 'Clothing', 'Units', 3800),
('Thermal Socks', 'Clothing', 'Boxes', 950);




INSERT INTO Resource_Allocation (resource_id, shelter_id, team_id, quantity_allocated, allocation_date)
VALUES
(1, 1, NULL, 800, '2023-02-08'),
(1, 2, NULL, 1200, '2023-02-10'),
(1, 3, NULL, 900, '2023-02-09'),
(2, 1, NULL, 300, '2023-02-09'),
(4, 2, NULL, 400, '2023-02-11'),
(6, 3, NULL, 500, '2023-02-10'),
(9, 1, NULL, 120, '2023-02-08'),
(9, NULL, 1, 150, '2023-02-07'),
(10, NULL, 7, 200, '2023-02-08'),
(13, 2, NULL, 250, '2023-02-09'),
(13, 3, NULL, 150, '2023-02-10'),
(14, 2, NULL, 400, '2023-02-11'),
(18, 1, NULL, 500, '2023-02-12'),
(19, 2, NULL, 800, '2023-02-12'),
(15, 1, 7, 5, '2023-02-09'),
(1, 4, NULL, 300, '2024-07-16'),
(8, 4, NULL, 350, '2024-07-17'),
(16, NULL, 5, 200, '2024-07-16'),
(3, NULL, 5, 100, '2024-07-16'),
(2, 7, NULL, 200, '2024-05-14'),
(5, 7, NULL, 250, '2024-05-14'),
(15, NULL, 4, 10, '2024-05-13'),
(16, NULL, 4, 150, '2024-05-14'),
(1, 8, NULL, 250, '2024-08-06'),
(2, NULL, 11, 400, '2024-08-03'),
(3, NULL, 11, 150, '2024-08-04'),
(1, 5, NULL, 350, '2025-09-03'),
(7, 5, NULL, 60, '2025-09-03'),
(14, 5, 2, 300, '2025-09-04'),
(12, NULL, 3, 30, '2025-06-19'),
(11, NULL, 3, 100, '2025-06-20'),
(20, 5, NULL, 200, '2025-09-04');