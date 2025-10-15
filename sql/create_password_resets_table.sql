-- Password resets tablosunu oluştur
CREATE TABLE password_resets (
    id SERIAL PRIMARY KEY,
    email VARCHAR(100) NOT NULL,
    verification_code VARCHAR(6) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    used BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (email) REFERENCES users(email)
);

-- İndeksler
CREATE INDEX idx_password_resets_email ON password_resets(email);
CREATE INDEX idx_password_resets_code ON password_resets(verification_code);

-- Açıklama ekle
COMMENT ON TABLE password_resets IS 'Şifre sıfırlama kodlarını içeren tablo';
COMMENT ON COLUMN password_resets.id IS 'Otomatik artan benzersiz ID';
COMMENT ON COLUMN password_resets.email IS 'Kullanıcının e-posta adresi';
COMMENT ON COLUMN password_resets.verification_code IS '6 haneli doğrulama kodu';
COMMENT ON COLUMN password_resets.created_at IS 'Kodun oluşturulma tarihi';
COMMENT ON COLUMN password_resets.used IS 'Kodun kullanılıp kullanılmadığı'; 