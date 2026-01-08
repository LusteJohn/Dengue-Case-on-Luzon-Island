<?php 
require_once('config.php');
$cn = new config();
$conn = $cn->connectDB();

header('Content-Type: application/json');

if (isset($_POST['action']) && $_POST['action'] === 'getDengueCasesData') {
    $sql = "SELECT pp.id AS population_id, pp.province, dc.dengue_cases, dc.dengue_deaths
            FROM ph_population pp
            LEFT JOIN dengue_cases dc ON pp.id = dc.id
            WHERE pp.island_group = 'Luzon'"; // FILTERS ONLY LUZON

    $stmt = $conn->prepare($sql);
    $stmt->execute();
    $result = $stmt->get_result();

    $data = [];
    while ($row = $result->fetch_assoc()) {
        if ($row['dengue_cases'] > 0) {
            $data[] = [
                'province' => $row['province'],  // Using province instead of path
                'status' => 'dengue_cases',
                'count' => $row['dengue_cases']
            ];
        }
        if ($row['dengue_deaths'] > 0) {
            $data[] = [
                'province' => $row['province'],
                'status' => 'dengue_deaths',
                'count' => $row['dengue_deaths']
            ];
        }
    }

    echo json_encode($data);

    $stmt->close();
    $conn->close();
} else {
    echo json_encode(["error" => "Invalid action"]);
}
?>
