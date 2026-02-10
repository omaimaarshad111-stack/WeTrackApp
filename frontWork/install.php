<?php
// install.php - Run once to set up database
if (file_exists('.env')) {
    die('System already installed. Remove .env file to reinstall.');
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $config = [
        'DB_HOST' => $_POST['db_host'],
        'DB_USER' => $_POST['db_user'],
        'DB_PASS' => $_POST['db_pass'],
        'DB_NAME' => $_POST['db_name'],
        'ADMIN_USER' => $_POST['admin_user'],
        'ADMIN_PASS' => password_hash($_POST['admin_pass'], PASSWORD_DEFAULT),
        'JWT_SECRET' => bin2hex(random_bytes(32)),
        'ENVIRONMENT' => 'production'
    ];
    
    // Create .env file
    $envContent = '';
    foreach ($config as $key => $value) {
        $envContent .= "$key=\"$value\"\n";
    }
    
    file_put_contents('.env', $envContent);
    
    // Create database tables
    $conn = new mysqli($config['DB_HOST'], $config['DB_USER'], $config['DB_PASS']);
    
    if ($conn->connect_error) {
        die("Connection failed: " . $conn->connect_error);
    }
    
    // Create database
    $conn->query("CREATE DATABASE IF NOT EXISTS {$config['DB_NAME']}");
    $conn->select_db($config['DB_NAME']);
    
    // Import SQL from schema.sql
    $sql = file_get_contents('schema.sql');
    $conn->multi_query($sql);
    
    echo "Installation complete! Please delete install.php for security.";
    exit;
}
?>
<!DOCTYPE html>
<html>
<head>
    <title>Install WeTrack</title>
</head>
<body>
    <h2>WeTrack Installation</h2>
    <form method="POST">
        <h3>Database Configuration</h3>
        <input type="text" name="db_host" placeholder="Database Host" value="localhost" required>
        <input type="text" name="db_user" placeholder="Database User" required>
        <input type="password" name="db_pass" placeholder="Database Password">
        <input type="text" name="db_name" placeholder="Database Name" value="bus_tracking" required>
        
        <h3>Admin Account</h3>
        <input type="text" name="admin_user" placeholder="Admin Username" required>
        <input type="password" name="admin_pass" placeholder="Admin Password" required>
        
        <button type="submit">Install</button>
    </form>
</body>
</html>