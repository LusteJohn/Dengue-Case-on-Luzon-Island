$(document).ready(function() {
    getCode();
    loadData();

    function getCode() {
        $.ajax({
            url: 'includes/getCodeData.php',  // Ensure this path is correct
            method: 'POST',
            data: { action: 'getRecord' },
            dataType: 'json',
            success: function(response) {
                console.log(response); // Debug: Check what is returned
    
                const dropdown = $('#province');
                dropdown.empty().append('<option value="">Select Province</option>'); // Reset dropdown
    
                if (response.success && response.data.length > 0) {
                    response.data.forEach(function(province) {
                        dropdown.append(`<option value="${province.id}">${province.province}</option>`);
                    });
                } else {
                    console.warn('No provinces found:', response.message);
                }
            },
            error: function(xhr, status, error) {
                console.error('Error fetching provinces:', error);
            }
        });
    }    

    // function to add new data record
    $("#frmAdd").submit(function(e){
        e.preventDefault();
        var formData = $(this).serialize();
        formData+="&action=addrecord";

        console.log("Form Data Sent: ", formData); 

        $.ajax({
            type: 'POST',
            url: 'includes/getCodeData.php',
            data: formData,
            dataType: 'json',
            success: function(response) {
                if(response.success) {
                    Swal.fire({
                        title: "Success",
                        text: response.message,
                        icon: "success"
                    }).then(() => {
                        loadData(); // Reload data after success
                    });
                }
                else {
                    Swal.fire({
                        title: "Error",
                        text: response.message,
                        icon: "error"
                    });
                }
                $("#frmAdd").trigger('reset');
            },
            error: function(xhr, status, error) {
                console.error('Error adding record:', error);
            }
        })
    })

    // function to view the data table
    function loadData() {
        let dataTable = $('#tbl_info').DataTable();
        $.ajax({
            type: "POST",
            url: 'includes/getCodeData.php',
            data: { action: 'getData' },
            dataType: 'json',
            success: function(response) {
                console.log(response.data);
                dataTable.clear(); // Clear any existing data
                $.each(response.data, function(index, child) {
                    dataTable.row.add([
                        child.cases_id,
                        child.dengue_cases,
                        child.dengue_deaths,
                        child.province,
                        `<button class='btn btn-sm btn-primary edit' data-id='${child.cases_id}'><i class='fa fa-edit'></i></button>
                        <button class='btn btn-sm btn-danger delete' data-id='${child.cases_id}'><i class='fa fa-trash'></i></button>`
                    ]);
                });
                dataTable.draw(); // Re-render the table
            },
            error: function(xhr, status, error) {
                console.error('Error:', error);
            }
        });
    }

    // Function to Delete Record
    $(document).on("click", ".delete", function() {
        let id = $(this).data("id");
        console.log("Deleting ID:", id); // Debugging log
    
        Swal.fire({
            title: "Are you sure?",
            text: "This record will be deleted permanently!",
            icon: "warning",
            showCancelButton: true,
            confirmButtonColor: "#d33",
            cancelButtonColor: "#3085d6",
            confirmButtonText: "Yes, delete it!"
        }).then((result) => {
            if (result.isConfirmed) {
                $.ajax({
                    type: "POST",
                    url: "includes/getCodeData.php",
                    data: { action: "deleteRecord", cases_id: id },
                    dataType: "json",
                    success: function(response) {
                        Swal.fire({
                            title: response.success ? "Deleted!" : "Error!",
                            text: response.message,
                            icon: response.success ? "success" : "error"
                        }).then(() => {
                            if (response.success) {
                                loadData(); // Reload table after deleting
                            }
                        });
                    },
                    error: function(xhr, status, error) {
                        console.error("Error deleting record:", error);
                    }
                });
            }
        });
    });

    // Function to open edit modal
    $(document).on("click", ".edit", function () {
        let id = $(this).data("id");

        // Fetch existing data
        $.ajax({
            type: "POST",
            url: "includes/getCodeData.php",
            data: { action: "getSingleRecord", cases_id: id },
            dataType: "json",
            success: function (response) {
                if (response.success) {
                    $("#editCasesId").val(response.data.cases_id);
                    $("#editDengueCases").val(response.data.dengue_cases);
                    $("#editDengueDeaths").val(response.data.dengue_deaths);
                    $("#editModal").modal("show");
                } else {
                    Swal.fire("Error!", response.message, "error");
                }
            },
            error: function (xhr, status, error) {
                console.error("Error fetching record:", error);
            }
        });
    });

    // Function to update record
    $("#updateForm").on("submit", function (e) {
        e.preventDefault();

        let cases_id = $("#editCasesId").val();
        let dengue_cases = $("#editDengueCases").val();
        let dengue_deaths = $("#editDengueDeaths").val();

        $.ajax({
            type: "POST",
            url: "includes/getCodeData.php",
            data: {
                action: "updateRecord",
                cases_id: cases_id,
                dengue_cases: dengue_cases, // Ensure correct variable name
                dengue_deaths: dengue_deaths // Ensure correct variable name
            },
            dataType: "json",
            success: function (response) {
                Swal.fire({
                    title: response.success ? "Updated!" : "Error!",
                    text: response.message,
                    icon: response.success ? "success" : "error"
                }).then(() => {
                    if (response.success) {
                        $("#editModal").modal("hide");
                        loadData(); // Reload the table
                    }
                });
            },
            error: function (xhr, status, error) {
                console.error("Error updating record:", xhr.responseText); // Log full response
            }
        });
    });
});
