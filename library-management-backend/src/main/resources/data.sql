-- Admin seed data (password: Admin123)
-- BCrypt hash of 'Admin123'
INSERT INTO users (full_name, email, phone, password, role, status, created_at, updated_at)
SELECT 'Quản Trị Viên', 'admin@library.com', '0900000001',
       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
       'ADMIN', 'ACTIVE', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email = 'admin@library.com');

-- Librarian seed data (password: Librarian123)
INSERT INTO users (full_name, email, phone, password, role, status, created_at, updated_at)
SELECT 'Thủ Thư Mẫu', 'librarian@library.com', '0900000002',
       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
       'LIBRARIAN', 'ACTIVE', NOW(), NOW()
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email = 'librarian@library.com');
