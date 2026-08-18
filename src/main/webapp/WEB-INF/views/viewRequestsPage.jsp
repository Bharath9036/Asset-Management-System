<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Asset Requests</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>Asset Requests</h1>

                <p>
                    Review and manage employee asset requests
                </p>

            </div>

            <form action="/companyAdmin">

                <button
                    type="submit"
                    class="btn btn-secondary">

                    Back to Company Admin

                </button>

            </form>

        </div>


        <!-- Requests Table -->

        <div class="table-card">

            <table class="data-table">

                <thead>

                    <tr>

                        <th>ID</th>

                        <th>Employee</th>

                        <th>Asset Code</th>

                        <th>Asset Name</th>

                        <th>Category</th>

                        <th>Reason</th>

                        <th>Requested At</th>

                        <th>Status</th>

                        <th>Action</th>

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


        // Load requests

        async function loadRequests() {

            try {

                const response =
                    await fetch(
                        "/companyAdmin/asset/requests"
                    );


                console.log(
                    "Status:",
                    response.status
                );


                const result =
                    await response.text();


                console.log(
                    "Response:",
                    result
                );


                if (!response.ok) {

                    document.getElementById(
                        "message"
                    ).innerText =
                        "Failed to load requests. Status: "
                        + response.status
                        + " : "
                        + result;

                    return;

                }


                if (!result || result.trim() === "") {

                    document.getElementById(
                        "message"
                    ).innerText =
                        "Backend returned an empty response.";

                    return;

                }


                const requests =
                    JSON.parse(result);


                console.log(
                    "Asset Requests:",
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
                        "No pending requests" +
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


                        // Employee

                        const employeeCell =
                            document.createElement(
                                "td"
                            );

                        employeeCell.innerText =
                            request.employee != null
                                ? request.employee.fullName
                                : "N/A";


                        // Asset Code

                        const codeCell =
                            document.createElement(
                                "td"
                            );

                        codeCell.innerText =
                            request.asset != null
                                ? request.asset.assetCode
                                : "N/A";


                        // Asset Name

                        const nameCell =
                            document.createElement(
                                "td"
                            );

                        nameCell.innerText =
                            request.asset != null
                                ? request.asset.name
                                : "N/A";


                        // Category

                        const categoryCell =
                            document.createElement(
                                "td"
                            );

                        categoryCell.innerText =
                            request.asset != null
                                ? request.asset.category
                                : "N/A";


                        // Reason

                        const reasonCell =
                            document.createElement(
                                "td"
                            );

                        reasonCell.innerText =
                            request.reason != null
                                ? request.reason
                                : "-";


                        // Requested At

                        const requestedAtCell =
                            document.createElement(
                                "td"
                            );

                        requestedAtCell.innerText =
                            request.requestedAt != null
                                ? request.requestedAt
                                : "-";


                        // Status

                        const statusCell =
                            document.createElement(
                                "td"
                            );

                        statusCell.innerText =
                            request.status;


                        // Action

                        const actionCell =
                            document.createElement(
                                "td"
                            );


                        // Approve button

                        const approveButton =
                            document.createElement(
                                "button"
                            );


                        approveButton.innerText =
                            "Approve";


                        approveButton.className =
                            "btn btn-success btn-small";


                        approveButton.onclick =
                            function() {

                                approveRequest(
                                    request.id
                                );

                            };


                        // Reject button

                        const rejectButton =
                            document.createElement(
                                "button"
                            );


                        rejectButton.innerText =
                            "Reject";


                        rejectButton.className =
                            "btn btn-danger btn-small";


                        rejectButton.onclick =
                            function() {

                                rejectRequest(
                                    request.id
                                );

                            };


                        actionCell.appendChild(
                            approveButton
                        );


                        actionCell.appendChild(
                            document.createTextNode(
                                " "
                            )
                        );


                        actionCell.appendChild(
                            rejectButton
                        );


                        // Add cells

                        row.appendChild(
                            idCell
                        );

                        row.appendChild(
                            employeeCell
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
                            requestedAtCell
                        );

                        row.appendChild(
                            statusCell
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


        // Approve request

        async function approveRequest(id) {

            const confirmApprove =
                confirm(
                    "Are you sure you want to approve this request?"
                );


            if (!confirmApprove) {

                return;

            }


            try {

                const response =
                    await fetch(
                        "/companyAdmin/asset/request/approve/"
                        + id,
                        {

                            method: "PUT"

                        }
                    );


                const result =
                    await response.text();


                if (response.ok) {

                    alert(
                        "Request approved successfully."
                    );


                    loadRequests();

                } else {

                    alert(
                        result ||
                        "Failed to approve request."
                    );

                }


            } catch (error) {

                console.error(
                    error
                );


                alert(
                    "Something went wrong."
                );

            }

        }


        // Reject request

        async function rejectRequest(id) {

            const confirmReject =
                confirm(
                    "Are you sure you want to reject this request?"
                );


            if (!confirmReject) {

                return;

            }


            try {

                const response =
                    await fetch(
                        "/companyAdmin/asset/request/reject/"
                        + id,
                        {

                            method: "PUT"

                        }
                    );


                const result =
                    await response.text();


                if (response.ok) {

                    alert(
                        "Request rejected successfully."
                    );


                    loadRequests();

                } else {

                    alert(
                        result ||
                        "Failed to reject request."
                    );

                }


            } catch (error) {

                console.error(
                    error
                );


                alert(
                    "Something went wrong."
                );

            }

        }


        loadRequests();

    </script>

</body>

</html>