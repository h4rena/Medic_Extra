<?php
$config = require __DIR__ . '/config.php';

function require_auth(array $config): void {
    $user = $_SERVER['PHP_AUTH_USER'] ?? null;
    $pass = $_SERVER['PHP_AUTH_PW'] ?? null;
    if ($user !== $config['public_user'] || $pass !== $config['public_password']) {
        header('WWW-Authenticate: Basic realm="Medic Patient"');
        http_response_code(401);
        header('Content-Type: text/html; charset=UTF-8');
        echo '<h1>401</h1><p>Authentification requise.</p>';
        exit;
    }
}

function fetch_patient(string $id, array $config): ?array {
    $cookie = tempnam(sys_get_temp_dir(), 'medic_cookie_');
    $loginUrl = rtrim($config['api_base'], '/') . '/login';
    $apiUrl = rtrim($config['api_base'], '/') . '/api/patient?id=' . rawurlencode($id);

    $ch = curl_init($loginUrl);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POST => true,
        CURLOPT_POSTFIELDS => http_build_query([
            'login' => $config['api_login'],
            'mot_de_passe' => $config['api_password'],
        ]),
        CURLOPT_COOKIEJAR => $cookie,
        CURLOPT_COOKIEFILE => $cookie,
        CURLOPT_HEADER => false,
    ]);
    curl_exec($ch);
    $loginCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);

    if ($loginCode < 200 || $loginCode >= 400) {
        @unlink($cookie);
        http_response_code(502);
        echo '<h1>502</h1><p>Service patient indisponible.</p>';
        exit;
    }

    $ch = curl_init($apiUrl);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_HTTPGET => true,
        CURLOPT_COOKIEJAR => $cookie,
        CURLOPT_COOKIEFILE => $cookie,
        CURLOPT_HTTPHEADER => ['Accept: application/json'],
    ]);
    $body = curl_exec($ch);
    $code = curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);
    @unlink($cookie);

    if ($code === 404) {
        return null;
    }
    if ($code !== 200 || $body === false || trim($body) === '' || trim($body) === 'null') {
        return null;
    }

    $data = json_decode($body, true);
    return is_array($data) ? $data : null;
}

function h(?string $value): string {
    return htmlspecialchars($value ?? '', ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}

require_auth($config);

$id = $_GET['id'] ?? '';
if ($id === '' && isset($_SERVER['REQUEST_URI'])) {
    $path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH) ?? '';
    if (preg_match('#/patients/([^/?]+)#', $path, $m)) {
        $id = urldecode($m[1]);
    }
}
$id = trim($id);
if ($id === '' || !preg_match('/^[A-Za-z0-9_-]+$/', $id)) {
    http_response_code(400);
    header('Content-Type: text/html; charset=UTF-8');
    echo '<h1>400</h1><p>Identifiant patient invalide.</p>';
    exit;
}

$patient = fetch_patient($id, $config);
if ($patient === null) {
    http_response_code(404);
    header('Content-Type: text/html; charset=UTF-8');
    echo '<h1>404</h1><p>Patient introuvable.</p>';
    exit;
}

$qrFile = rtrim($config['qr_dir'], '/') . '/' . $id . '/qrcode/' . $id . '_qrcode.jpeg';
$qrUrl = '/cdn/patient/' . rawurlencode($id) . '/qrcode/' . rawurlencode($id) . '_qrcode.jpeg';
header('Content-Type: text/html; charset=UTF-8');
?>
<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Patient <?= h($patient['id_patient'] ?? $id) ?></title>
  <style>
    body { font-family: Arial, sans-serif; background:#f6f7fb; color:#222; margin:0; padding:24px; }
    .card { max-width:760px; margin:0 auto; background:#fff; border:1px solid #ddd; border-radius:10px; padding:24px; }
    h1 { margin-top:0; }
    .grid { display:grid; grid-template-columns: 180px 1fr; gap:10px 16px; }
    .label { color:#666; }
    .qr { margin-top:24px; }
    img { max-width:260px; border:1px solid #ddd; padding:8px; background:#fff; }
    code { background:#f2f2f2; padding:2px 6px; border-radius:4px; }
  </style>
</head>
<body>
  <div class="card">
    <h1>Fiche patient</h1>
    <div class="grid">
      <div class="label">ID</div><div><code><?= h($patient['id_patient'] ?? $id) ?></code></div>
      <div class="label">Nom</div><div><?= h($patient['nom'] ?? '') ?></div>
      <div class="label">Prénom</div><div><?= h($patient['prenom'] ?? '') ?></div>
      <div class="label">Contact</div><div><?= h($patient['contact'] ?? '') ?></div>
      <div class="label">Email</div><div><?= h($patient['email'] ?? '') ?></div>
    </div>
    <div class="qr">
      <h2>QR code</h2>
      <?php if (is_file($qrFile)): ?>
        <p><a href="<?= h($qrUrl) ?>" target="_blank" rel="noopener">Ouvrir l'image</a></p>
        <img src="<?= h($qrUrl) ?>" alt="QR code patient <?= h($id) ?>">
      <?php else: ?>
        <p>QR code non généré pour ce patient.</p>
      <?php endif; ?>
    </div>
  </div>
</body>
</html>
