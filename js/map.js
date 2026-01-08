$(document).ready(function() {
    $.ajax({
        url: 'includes/get_data.php',
        method: 'POST',
        data: { action: "getDengueCasesData" },
        dataType: 'json',
        success: function(data) {
            console.log("Dengue Data:", data);

            const provinceIcons = {};
            const mapElement = document.getElementById('svg-element');

            if (!mapElement) {
                console.error("SVG map element (#svg-element) not found.");
                return;
            }

            const iconUrl = "icons/users-solid.svg"; 

            // Utility: Load and customize SVG
            function loadAndColorSVG(url, fillColor, size, x, y, callback) {
                fetch(url)
                    .then(res => res.text())
                    .then(svgText => {
                        const parser = new DOMParser();
                        const svgDoc = parser.parseFromString(svgText, 'image/svg+xml');
                        const svg = svgDoc.documentElement;

                        svg.setAttribute('x', x - size / 2);
                        svg.setAttribute('y', y - size / 2);
                        svg.setAttribute('width', size);
                        svg.setAttribute('height', size);
                        svg.setAttribute('class', 'dengue-icon');

                        svg.querySelectorAll('path').forEach(path => {
                            path.setAttribute('fill', fillColor);       // Fill color
                            path.setAttribute('stroke', '#000');        // Outline
                            path.setAttribute('stroke-width', '1');     // Outline width
                        });

                        callback(svg);
                    })
                    .catch(err => {
                        console.error("Error loading SVG:", err);
                    });
            }

            data.forEach(function(child) {
                const color = child.status === 'dengue_cases' ? '#FF5959' : '#FAD05A';

                const provincePath = document.getElementById(child.province);
                if (!provincePath) {
                    console.warn(`⚠️ Province "${child.province}" not found in SVG.`);
                    return;
                }

                const bbox = provincePath.getBBox();
                const cx = bbox.x + bbox.width / 2;
                const cy = bbox.y + bbox.height / 2;

                if (!provinceIcons[child.province]) {
                    provinceIcons[child.province] = [];
                }

                const minDimension = Math.min(bbox.width, bbox.height);
                const baseSize = minDimension * 0.15;
                const maxSize = minDimension * 0.25;
                const scaleFactor = 0.2;
                const iconSize = Math.min(baseSize + (child.count * scaleFactor), maxSize);

                const spreadAngle = (provinceIcons[child.province].length / 6) * 2 * Math.PI;
                const spreadDistance = iconSize * 1.2;
                const offsetX = Math.cos(spreadAngle) * spreadDistance;
                const offsetY = Math.sin(spreadAngle) * spreadDistance;

                // Load the SVG icon and append it
                loadAndColorSVG(iconUrl, color, iconSize, cx + offsetX, cy + offsetY, function(svgIcon) {
                    const provinceGroup = provincePath.closest('g') || mapElement;
                    provinceGroup.appendChild(svgIcon);

                    // Create count text UNDER the icon
                    const text = document.createElementNS('http://www.w3.org/2000/svg', 'text');
                    text.setAttribute('x', cx + offsetX); // Center aligned
                    text.setAttribute('y', cy + offsetY + iconSize / 2 + 0.1); // 10px below icon bottom
                    text.setAttribute('text-anchor', 'middle');
                    text.setAttribute('dominant-baseline', 'hanging'); // Align top of text box to y
                    text.setAttribute('fill', '#000');
                    text.setAttribute('font-size', '3px');
                    text.setAttribute('font-weight', 'bold');
                    text.textContent = child.count;

                    provinceGroup.appendChild(text);
                });

                provinceIcons[child.province].push(child.count);
            });
        },
        error: function(xhr, status, error) {
            console.log('AJAX Error:', error);
        }
    });
});
