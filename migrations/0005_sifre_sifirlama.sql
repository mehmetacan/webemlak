-- "Şifremi unuttum": e-postayla gönderilen tek kullanımlık sıfırlama bağlantıları
CREATE TABLE IF NOT EXISTS sifre_sifirlama (
  token_hash TEXT PRIMARY KEY,       -- bağlantı anahtarının SHA-256 özeti
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  bitis INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_sifre_sifirlama_user ON sifre_sifirlama(user_id);
