<?php
class config {
    function connectDB() {
        require_once("conn.php");
        $db =  new mysqli(H, U, P, DB, PR);
        
        return $db;
    }

    function clean($inputName) {
        $data = $_REQUEST[$inputName];
        $data = trim($data);
        $data = htmlspecialchars($data, ENT_QUOTES, 'UTF-8');

        return $data;
    }

}
?>