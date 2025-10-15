<?php
// Hata raporlamayı aç
error_reporting(E_ALL);
ini_set('display_errors', 1);

// TMDB API anahtarınızı buraya ekleyin
define('TMDB_API_KEY', '595b29f176d4e146a16d329e5bbbf3aa'); // Örnek API anahtarı, kendi anahtarınızı kullanın

// API anahtarını kontrol et
if (empty(TMDB_API_KEY)) {
    die('TMDB API anahtarı bulunamadı. Lütfen config.php dosyasını kontrol edin.');
}
?> 