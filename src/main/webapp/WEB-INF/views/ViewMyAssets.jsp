<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>My Assets</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>My Assets</h1>

                <p>
                    Assets currently assigned to you
                </p>

            </div>

            <form action="/employee">

                <button
                    type="submit"
                    class="btn btn-secondary">

                    Back to Employee

                </button>

            </form>

        </div>


        <!-- Assets Table -->

        <div class="table-card">

            <table class="data-table">

                <thead>

                    <tr>

                        <th>Assignment ID</th>

                        <th>Asset Code</th>

                        <th>Name</th>

                        <th>Category</th>

                        <th>Brand</th>

                        <th>Model</th>

                        <th>Assigned At</th>

                        <th>Action</th>

                    </tr>

                </thead>


                <tbody id="assetTable">

                    <tr>

                        <td
                            colspan="8"
                            class="loading-cell">

                            Loading...

                        </td>

                    </tr>

                </tbody>

            </table>

        </div>


        <p
            id="message"
            class="form-message">
        </p>

    </div>


    <script>

        async function loadMyAssets() {

            try {

                const response =
                    await fetch(
                        "/employee/assets/my"
                    );


                console.log(
                    "Status:",
                    response.status
                );


                if (!response.ok) {

                    document.getElementById(
                        "message"
                    ).innerText =
                        "Failed to load your assets. "
                        + "Status: "
                        + response.status;

                    return;

                }


                const assignments =
                    await response.json();


                console.log(
                    "My Assets:",
                    assignments
                );


                const table =
                    document.getElementById(
                        "assetTable"
                    );


                table.innerHTML = "";


                if (
                    assignments == null ||
                    assignments.length === 0
                ) {

                    table.innerHTML =
                        "<tr>" +
                        "<td colspan='8' class='empty-cell'>" +
                        "No assets assigned to you" +
                        "</td>" +
                        "</tr>";

                    return;

                }


                assignments.forEach(
                    function(assignment) {

                        const row =
                            document.createElement(
                                "tr"
                            );


                        // AssetAssignment ID

                        const idCell =
                            document.createElement(
                                "td"
                            );

                        idCell.innerText =
                            assignment.id;


                        // Asset Code

                        const codeCell =
                            document.createElement(
                                "td"
                            );

                        codeCell.innerText =
                            assignment.asset.assetCode;


                        // Asset Name

                        const nameCell =
                            document.createElement(
                                "td"
                            );

                        nameCell.innerText =
                            assignment.asset.name;


                        // Category

                        const categoryCell =
                            document.createElement(
                                "td"
                            );

                        categoryCell.innerText =
                            assignment.asset.category;


                        // Brand

                        const brandCell =
                            document.createElement(
                                "td"
                            );

                        brandCell.innerText =
                            assignment.asset.brand;


                        // Model

                        const modelCell =
                            document.createElement(
                                "td"
                            );

                        modelCell.innerText =
                            assignment.asset.model;


                        // Assigned At

                        const assignedAtCell =
                            document.createElement(
                                "td"
                            );


                        assignedAtCell.innerText =
                            assignment.assignedAt != null
                                ? assignment.assignedAt
                                : "-";


                        // Action

                        const actionCell =
                            document.createElement(
                                "td"
                            );


                        const returnButton =
                            document.createElement(
                                "button"
                            );


                        returnButton.innerText =
                            "Return";


                        returnButton.className =
                            "btn btn-danger btn-small";


                        returnButton.onclick =
                            function() {

                                returnAsset(
                                    assignment.id
                                );

                            };


                        actionCell.appendChild(
                            returnButton
                        );


                        // Add cells

                        row.appendChild(
                            idCell
                        );

                        row.appendChild(
                            codeCell
                        );

                        row.appendChild(
                            nameCell
                        );

                        row.appendChild(
                            categoryCell
                        );

                        row.appendChild(
                            brandCell
                        );

                        row.appendChild(
                            modelCell
                        );

                        row.appendChild(
                            assignedAtCell
                        );

                        row.appendChild(
                            actionCell
                        );


                        table.appendChild(
                            row
                        );

                    }
                );


            } catch (error) {

                console.error(
                    error
                );


                document.getElementById(
                    "message"
                ).innerText =
                    "Something went wrong. "
                    + error.message;

            }

        }


        // Return button

        function returnAsset(assignmentId) {

            const confirmReturn =
                confirm(
                    "Are you sure you want to return this asset?"
                );


            if (!confirmReturn) {

                return;

            }


            // Open return page using AssetAssignment ID

            window.location.href =
                "/employee/asset/return/"
                + assignmentId;

        }


        loadMyAssets();

    </script>

</body>

</html>