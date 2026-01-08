<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard</title>
    <link rel="stylesheet" href="css/bootstrap.min.css" />
    <link rel="stylesheet" href="font/css/all.css">
    <style>
        body {
            background-color: rgb(208, 237, 245);
        }
        .sidebar {
            width: 250px;
            height: 100vh;
            background-color: #446592;
            padding-top: 20px;
            position: fixed;
            top: 0;
            left: 0;
        }
        .sidebar a {
            padding: 10px 15px;
            display: block;
            color: white;
            text-decoration: none;
        }
        .sidebar a:hover {
            background-color: rgb(10, 85, 161);
        }
        .content {
            margin-left: 250px;
            padding-top: 60px;
        }
        header {
            background-color: #060608;
            position: fixed;
            width: 100%;
            top: 0;
            left: 250px;
            height: 50px;
            z-index: 1000;
        }
        .navbar-brand {
            color: #ffffff;
        }
        .btn-logout {
            background-color: #00ffff;
            color: #1a1a1a;
            padding: 5px 10px;
            border-radius: 5px;
            border: none;
        }
        .container {
            margin-left: 250px;
            padding-top: 80px;
        }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="text-center mb-3">
            <img src="your-logo.png" alt="Logo" class="img-fluid" style="width: 150px;">
        </div>
        <a href="dashboard.php" class="nav-link">Dashboard</a>
        <a href="#" class="nav-link active">Manage Cases</a>
        <a href="#" class="nav-link">Logout</a>
    </div>
    <header class="navbar fixed-top">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">Dengue Case on Luzon Island</a>
            <button class="btn-logout" onclick="logout()">Logout</button>
        </div>
    </header>
    <div class="container">
        <!-- Edit Modal -->
        <div class="modal fade" id="editModal" tabindex="-1" aria-labelledby="editModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="editModalLabel">Edit Record</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <form id="updateForm">
                            <input type="hidden" id="editCasesId">
                            <div class="mb-3">
                                <label for="editDengueCases" class="form-label">Dengue Cases</label>
                                <input type="number" class="form-control" id="editDengueCases" required>
                            </div>
                            <div class="mb-3">
                                <label for="editDengueDeaths" class="form-label">Dengue Deaths</label>
                                <input type="number" class="form-control" id="editDengueDeaths" required>
                            </div>
                            <button type="submit" class="btn btn-primary">Save Changes</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <div class="row mt-3">
            <div class="col-4">
                <form method="POST" id="frmAdd">
                    <div class="mb-3">
                        <label for="exampleFormControlInput1" class="form-label">Dengue Cases</label>
                        <input type="text" class="form-control" id="dcases" name="dcases" required>
                    </div>
                    <div class="mb-3">
                        <label for="exampleFormControlInput1" class="form-label">Dengue Deaths</label>
                        <input type="text" class="form-control" id="ddeaths" name="ddeaths" required>
                    </div>
                    <div class="mb-3">
                        <label for="exampleFormControlInput1" class="form-label">Province</label>
                        <select class="form-control" name="province" id="province" required>
                        <option value="">Select Province</option>
                        </select>
                    </div>
                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-sm btn-primary">Save</button>
                    </div>  
                </form>
            </div>
            <div class="col-8">
                <table class="table table-striped" id="tbl_info">
                    <thead>
                        <tr>
                        <th>ID</th>
                        <th>Dengue Cases</th>
                        <th>Dengue Deaths</th>
                        <th>Province</th>
                        <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Content Goes here -->
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <script src="js/jquery-3.7.1.min.js"></script>
    <script src="js/bootstrap.bundle.min.js"></script>
    <script src="js/sweetalert2.js"></script>
    <script src="js/dataTables.min.js"></script>
    <script src="js/record.js"></script>
</body>
</html>
