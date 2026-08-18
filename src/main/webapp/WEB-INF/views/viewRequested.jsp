<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>My Asset Requests</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>My Asset Requests</h1>

                <p>
                    Track the status of your asset requests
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


        <!-- Requests Table -->

        <div class="table-card">

            <table class="data-table">

                <thead>

                    <tr>

                        <th>ID</th>

                        <th>Asset Code</th>

                        <th>Asset Name</th>

                        <th>Category</th>

                        <th>Reason</th>

                        <th>Status</th>

                        <th>Requested At</th>

                        <th>Assigned At</th>

                        <th>Returned At</th>

                    </tr>

                </thead>


                <tbody id="requestTable">

                    <tr>

                        <td
                            colspan="9"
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

        async function loadMyRequests() {

            try {

                const response =
                    await fetch(
                        "/employee/asset/requests"
                    );


                console.log(
                    "Status:",
                    response.status
                );


                if (!response.ok) {

                    document.getElementById(
                        "message"
                    ).innerText =
                        "Failed to load requests. Status: "
                        + response.status;

                    return;

                }


                const requests =
                    await response.json();


                console.log(
                    "My Asset Requests:",
                    requests
                );


                const table =
                    document.getElementById(
                        "requestTable"
                    );


                table.innerHTML = "";


                if (
                    requests == null ||
                    requests.length === 0
                ) {

                    table.innerHTML =
                        "<tr>" +
                        "<td colspan='9' class='empty-cell'>" +
                        "No asset requests found" +
                        "</td>" +
                        "</tr>";

                    return;

                }


                requests.forEach(
                    function(request) {

                        const row =
                            document.createElement(
                                "tr"
                            );


                        // Request ID

                        const idCell =
                            document.createElement(
                                "td"
                            );

                        idCell.innerText =
                            request.id;


                        // Asset Code

                        const codeCell =
                            document.createElement(
                                "td"
                            );

                        codeCell.innerText =
                            request.asset.assetCode;


                        // Asset Name

                        const nameCell =
                            document.createElement(
                                "td"
                            );

                        nameCell.innerText =
                            request.asset.name;


                        // Category

                        const categoryCell =
                            document.createElement(
                                "td"
                            );

                        categoryCell.innerText =
                            request.asset.category;


                        // Reason

                        const reasonCell =
                            document.createElement(
                                "td"
                            );

                        reasonCell.innerText =
                            request.reason;


                        // Status

                        const statusCell =
                            document.createElement(
                                "td"
                            );

                        statusCell.innerText =
                            request.status;


                        // Requested At

                        const requestedAtCell =
                            document.createElement(
                                "td"
                            );

                        requestedAtCell.innerText =
                            request.requestedAt != null
                                ? request.requestedAt
                                : "-";


                        // Assigned At

                        const assignedAtCell =
                            document.createElement(
                                "td"
                            );

                        assignedAtCell.innerText =
                            request.assignedAt != null
                                ? request.assignedAt
                                : "-";


                        // Returned At

                        const returnedAtCell =
                            document.createElement(
                                "td"
                            );

                        returnedAtCell.innerText =
                            request.returnedAt != null
                                ? request.returnedAt
                                : "-";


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
                            reasonCell
                        );

                        row.appendChild(
                            statusCell
                        );

                        row.appendChild(
                            requestedAtCell
                        );

                        row.appendChild(
                            assignedAtCell
                        );

                        row.appendChild(
                            returnedAtCell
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


        loadMyRequests();

    </script>

</body>

</html>