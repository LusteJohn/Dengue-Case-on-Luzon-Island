$(document).ready(function () {
    var svg = $("#svg-element");
    var barChart;
    var donutChart;

    $("path").click(function (event) {
        event.stopPropagation();

        var pathId = $(this).attr("id");
        $("#text-display").html("<h3>You clicked on: " + pathId + "</h3>");
        $("#chart-container").show();
        $("#container3").show();
        
        var bbox = this.getBBox();
        var fixedZoomSize = 100;
        var padding = 5;

        var centerX = bbox.x + bbox.width / 2;
        var centerY = bbox.y + bbox.height / 2; 
        var maxWidth = 208.55392;
        var maxHeight = 205.44118;

        var newViewBoxX = Math.max(centerX - fixedZoomSize / 2, 0);
        var newViewBoxY = Math.max(centerY - fixedZoomSize / 2, 0);

        if (newViewBoxX + fixedZoomSize > maxWidth) newViewBoxX = maxWidth - fixedZoomSize;
        if (newViewBoxY + fixedZoomSize > maxHeight) newViewBoxY = maxHeight - fixedZoomSize;

        if (newViewBoxY < 0) newViewBoxY = 0;

        svg.css("transition", "all 0.5s ease-in-out");
        svg.attr("viewBox", `${newViewBoxX - padding} ${newViewBoxY - padding} ${fixedZoomSize + 2 * padding} ${fixedZoomSize + 2 * padding}`);

        // Send an AJAX request to fetch_data.php
        $.ajax({
            url: "includes/fetch_data.php",
            type: "POST",
            data: { action: 'getProvince', province: pathId },
            dataType: "json",
            success: function (response) {
                if (response.success) {
                    // Styling province details
                    $("#province-details").html(`
                        <strong style="color: blue;">Selected Province:</strong> <span style="color: green;">${response.province}</span> <br>
                        <strong style="color: blue;">Capital Name:</strong> <span style="color: green;">${response.capital}</span> <br>
                        <strong style="color: blue;">Region:</strong> <span style="color: green;">${response.region}</span>
                    `);
                } else {
                    $("#province-details").html(`<strong style="color: red;">Error:</strong> ${response.message}`);
                }
            },                      
            error: function (xhr, status, error) {
                console.error("AJAX Error: ", status, error);
                $("#province-details").html("<strong>Error fetching data.</strong>");
            }
        });

        // function for loading bar chart
        var barCtx = document.getElementById("myBarChart").getContext("2d");

        function getProvincePopulation(pathId) {
            $.ajax ({   
                'type' : 'POST',
                'url' : 'includes/fetch_data.php',
                'data' : {action: 'getPopulation', province: pathId},
                'dataType' : 'json',
                success: function(response) {
                    reloadBarChart(response.labels, response.datasets);
                },
                error: function(xhr, status, error) {
                    // do nothing
                }
            })
        }

        function reloadBarChart(labels, datasets) {
            if (barChart) {
                barChart.destroy();
            }

            barChart = new Chart(barCtx, {
                type: 'bar',
                data: {
                    labels: labels,
                    datasets: datasets.map(function(dataset) {
                        return {
                            label: dataset.label,
                            data: dataset.data,
                            backgroundColor: dataset.backgroundColor // Ensure individual colors for bars
                        };
                    })
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            labels: {
                                generateLabels: function(chart) {
                                    return chart.data.labels.map(function(label, index) {
                                        return {
                                            text: label,
                                            fillStyle: chart.data.datasets[0].backgroundColor[index]  // Color corresponding to each label
                                        };
                                    });
                                }
                            }
                        }
                    }
                }
            });
        }

        $("#provinceList").change(function() {
            var selectedProvince = $(this).val();
            getProvincePopulation(selectedProvince); // Pass the selected value
        });
        getProvincePopulation(pathId);

        // function to load the donut chart
        var donutCtx = document.getElementById("myDonutChart").getContext("2d");

        function getTopProvince(pathId) {
            $.ajax ({
                'type' : 'POST',
                'url' : 'includes/fetch_data.php',
                'data' : {action: 'getTopProvinces', province: pathId},
                'dataType' : 'json',
                success: function(response) {
                    reloadDonutChart(response.labels, response.data, response.backgroundColor);
                },
                error: function(xhr, status, error) {
                    // do nothing
                }
            })
        }

        function reloadDonutChart(labels, data, backgroundColor) {
            if (donutChart) {
                donutChart.destroy();
            }
        
            donutChart = new Chart(donutCtx, {
                type: 'doughnut',
                data: {
                    labels: labels,
                    datasets: [{
                        data: data, // Use data directly
                        backgroundColor: backgroundColor, // Use the colors array
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'right',
                            labels: {
                                padding: 10,
                                boxWidth: 10,
                                boxHeight: 10
                            }
                        }
                    }
                }
            });
        }
        
        $("#provinceList").change(function() {
            var selectedProvince = $(this).val();
            getTopProvince(selectedProvince); // Pass the selected value
        });
        getTopProvince(pathId);
    });

    $(document).click(function (event) {
        if (!$(event.target).closest("svg").length) {
            svg.css("transition", "all 0.5s ease-in-out");
            svg.attr("viewBox", "0 0 208.55392 205.44118");

            $("#province-details").html(""); // <h3>Click on a path to see the ID and zoom effect</h3>
            $('#chart-container').hide("");
            $('#container3').hide("");
        }
    });

    $(".nav-link").click(function() {
        // Remove 'active' class from all buttons
        $(".nav-link").removeClass("active");

        // Add 'active' class to the clicked button
        $(this).addClass("active");
    });
});
