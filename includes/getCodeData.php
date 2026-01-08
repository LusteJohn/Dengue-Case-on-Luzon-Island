<?php 
require_once('config.php');
$cn = new config();
$conn = $cn->connectDB();

header('Content-Type: application/json');

if (isset($_POST['action']) && $_POST['action'] === 'getRecord') {
    try {
        $sql = "SELECT id, province FROM ph_population WHERE island_group = 'Luzon' ORDER BY province ASC"; 
        $stmt = $conn->prepare($sql);
        $stmt->execute();
        $result = $stmt->get_result();

        $province = [];
        while ($row = $result->fetch_assoc()) {
            $province[] = [
                'id' => $row['id'],  
                'province' => $row['province']
            ];
        }

        $response = array("success" => true, "data" => $province);
    } 
    catch(Exception $e) {
        $response = array("success" => false, "message" => "Error: " . $e->getMessage());
    } 
    finally {
        $stmt->close();
    }

    echo json_encode($response);
    exit();
}

else if (isset($_POST['action']) && $_POST['action'] === 'addrecord') {
    try {
        $dcases = intval($_POST['dcases']);
        $ddeaths = intval($_POST['ddeaths']);
        $id = intval($_POST['province']);

        // Check if the record already exists
        $checkSql = "SELECT dengue_cases, dengue_deaths FROM dengue_cases WHERE id = ?";
        $checkStmt = $conn->prepare($checkSql);
        $checkStmt->bind_param("i", $id);
        $checkStmt->execute();
        $result = $checkStmt->get_result();

        if ($result->num_rows > 0) {
            // Record exists: update by adding values
            $row = $result->fetch_assoc();
            $newCases = $row['dengue_cases'] + $dcases;
            $newDeaths = $row['dengue_deaths'] + $ddeaths;

            $updateSql = "UPDATE dengue_cases SET dengue_cases = ?, dengue_deaths = ? WHERE id = ?";
            $updateStmt = $conn->prepare($updateSql);
            $updateStmt->bind_param("iii", $newCases, $newDeaths, $id);

            if ($updateStmt->execute()) {
                $response = array("success" => true, "message" => "Record Updated!");
            } else {
                $response = array("success" => false, "message" => "Failed to Update Record!");
            }

            $updateStmt->close();
        } else {
            // No existing record: insert new
            $insertSql = "INSERT INTO dengue_cases (id, dengue_cases, dengue_deaths) VALUES (?, ?, ?)";
            $insertStmt = $conn->prepare($insertSql);
            $insertStmt->bind_param('iii', $id, $dcases, $ddeaths);

            if ($insertStmt->execute()) {
                $response = array("success" => true, "message" => "Record Saved!");
            } else {
                $response = array("success" => false, "message" => "Failed to Save Record!");
            }

            $insertStmt->close();
        }

        $checkStmt->close();
    } catch (Exception $e) {
        $response = array("success" => false, "message" => "Error: " . $e->getMessage());
    }

    echo json_encode($response);
}

elseif(isset($_POST['action']) && $_POST['action']=="getData") {
    try{
        $sql = "SELECT dc.cases_id, dc.dengue_cases, dc.dengue_deaths, pp.province
                FROM dengue_cases dc
                INNER JOIN ph_population pp
                ON dc.id = pp.id";
        $stmt = $conn->prepare($sql);
        $stmt->execute();
        $result = $stmt->get_result();

        if($result->num_rows > 0) {
            $child = $result->fetch_all(MYSQLI_ASSOC);
            $response = array("success" => true, "data" =>$child);
        }
        else {
            $response = array("success" => false, "message" => "Not Record Found in the Database!");
        }
    }
    catch(Exception $e) {
        $response = array("success" => false, "message" => "Error: " . $e->getMessage());
    }
    finally {
        $conn->close();
    }

    echo json_encode($response);
}

else if (isset($_POST['action']) && $_POST['action'] === 'getSingleRecord') {
    try {
        if (!isset($_POST['cases_id'])) {
            throw new Exception("Missing case ID.");
        }

        $cases_id = intval($_POST['cases_id']);
        $sql = "SELECT cases_id, dengue_cases, dengue_deaths FROM dengue_cases WHERE cases_id = ?";
        $stmt = $conn->prepare($sql);
        $stmt->bind_param("i", $cases_id);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result->num_rows > 0) {
            $data = $result->fetch_assoc();
            $response = array("success" => true, "data" => $data);
        } else {
            $response = array("success" => false, "message" => "Record not found.");
        }
    } catch (Exception $e) {
        $response = array("success" => false, "message" => "Error: " . $e->getMessage());
    } finally {
        $stmt->close();
    }

    echo json_encode($response);
}


else if (isset($_POST['action']) && $_POST['action'] === 'updateRecord') {
    try {
        $cases_id = intval($_POST['cases_id']);
        $dengue_cases = intval($_POST['dengue_cases']);
        $dengue_deaths = intval($_POST['dengue_deaths']);

        $sql = "UPDATE dengue_cases SET dengue_cases = ?, dengue_deaths = ? WHERE cases_id = ?";
        $stmt = $conn->prepare($sql);
        $stmt->bind_param('iii', $dengue_cases, $dengue_deaths, $cases_id);

        if($stmt->execute()) {
            $response = array("success" => true, "message" => "Record Saved!");
        }
        else {
            $response = array("success" => false, "message" => "Failed to Save Record!");
        }
    }
    catch(Exception $e) {
        $response = array("success" => false, "message" => "Error: " . $e->getMessage());
    }
    finally {
        $stmt->close();
    }

    echo json_encode($response);
}

else if (isset($_POST['action']) && $_POST['action'] === 'deleteRecord') {
    try {
        $cases_id = intval($_POST['cases_id']); // Get the ID from the request

        $sql = "DELETE FROM dengue_cases WHERE cases_id = ?";
        $stmt = $conn->prepare($sql);
        $stmt->bind_param("i", $cases_id); // Bind parameter
        $stmt->execute();

        if ($stmt->affected_rows > 0) {
            $response = array("success" => true, "message" => "Record deleted successfully.");
        } else {
            $response = array("success" => false, "message" => "No record found with the given ID.");
        }
    } catch (Exception $e) {
        $response = array("success" => false, "message" => "Error: " . $e->getMessage());
    }
    finally {
        $conn->close();
    }

    echo json_encode($response);
}
?>