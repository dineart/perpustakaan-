<?php
require_once('./vendor/autoload.php');
ORM::configure('mysql:host=localhost;dbname=perpustakaan');
ORM::configure('username', 'root');
ORM::configure('password', '');
ORM::configure('logging', true);
