<?php
require_once('config.php');
$cn = new config();
$conn = $cn->connectDB();

if(isset($_POST['action']) && $_POST['action'] == "getProvince") {
    try {
        $province = $_POST['province'];

        $sql = "SELECT province, capital, region FROM ph_population WHERE province = ?";
        $stmt = $conn->prepare($sql);
        $stmt->bind_param("s", $province);
        $stmt->execute();
        $result = $stmt->get_result();
    
        if ($row = $result->fetch_assoc()) {
            $data = [
                "success" => true,
                "province" => $row['province'],
                "capital" => $row['capital'],
                "region" => $row['region']
            ];
        } else {
            $data = ["success" => false, "message" => "No data found for " . htmlspecialchars($province)];
        }

        $stmt->close();
        $conn->close();
    } catch(Exception $e) {
        $data = ["success" => false, "message" => "Failed to retrieve data!"];
    }

    header("Content-Type: application/json");
    echo json_encode($data);
    exit;
}


else if(isset($_POST['action']) && $_POST['action'] == "getPopulation") {
    try {
        $province = $_POST['province'];

        $sql = "SELECT province, year_2000, year_2010, year_2015, year_2020 FROM ph_population WHERE province = ?";
        $stmt = $conn->prepare($sql);
        $stmt->bind_param("s", $province);
        $stmt->execute();
        $result = $stmt->get_result();
    
        $data = [];
        $colors = ['#FF5959', '#FAD05A', '#49BEB6', '#075F63']; // Different colors for courses

        $data['labels'] = ['Year 2000', 'Year 2010', 'Year 2015', 'Year 2020'];; 
        $data['datasets'] = [];

        if ($result->num_rows > 0) {
            while ($row = $result->fetch_assoc()) {
                $dataset = [
                    'label' => $row['province'], // province name as dataset label
                    'data' => [
                        $row['year_2000'],
                        $row['year_2010'],
                        $row['year_2015'],
                        $row['year_2020']
                    ],
                    'backgroundColor' => $colors
                ];
                $data['datasets'][] = $dataset; // Append dataset
            }
        }
        
        $conn->close();
    }

    catch(Exception $e) {
        $response = array("success" => false, "message" => "Failed to Save Record!");
    }
        
    finally {
        $stmt->close();
    }
        
        // Return JSON
    header("Content-Type: application/json");
    echo json_encode($data);
    
}
else if (isset($_POST['action']) && $_POST['action'] == "getTopProvinces") {
    try {
        $province = $_POST['province']; 

        $sql = "SELECT dc.dengue_cases, dc.dengue_deaths
                FROM dengue_cases dc
                INNER JOIN ph_population pp
                ON dc.id = pp.id
                WHERE pp.province = ?";
        $stmt = $conn->prepare($sql);
        $stmt->bind_param("s", $province);
        $stmt->execute();
        $result = $stmt->get_result();
    
        $data = [];
        $colors = ['#FF5959', '#FAD05A']; // Colors for the chart

        $data['labels'] = ['Dengue Cases', 'Dengue Deaths']; 
        $data['datasets'] = [];

        if ($result->num_rows > 0) {
            $row = $result->fetch_assoc();
            $data['data'] = [$row['dengue_cases'], $row['dengue_deaths']];
            $data['backgroundColor'] = $colors;
        } else {
            $data['data'] = [0, 0]; // Default values if no records are found
            $data['backgroundColor'] = $colors;
        }
        
        header("Content-Type: application/json");
        echo json_encode($data);
    }
    catch(Exception $e) {
        echo json_encode(array("success" => false, "message" => "Failed to fetch data!"));
    }
    finally {
        $stmt->close();
        $conn->close();
    }
}



?>