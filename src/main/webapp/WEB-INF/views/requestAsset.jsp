<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Available Assets</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>Available Assets</h1>

                <p>
                    Browse assets available for request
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

                        <th>ID</th>

                        <th>Asset Code</th>

                        <th>Name</th>

                        <th>Category</th>

                        <th>Action</th>

                    </tr>

                </thead>


                <tbody id="assetTable">

                    <tr>

                        <td
                            colspan="5"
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

        async function loadAvailableAssets() {

            try {

                const response =
                    await fetch(
                        "/employee/assets/available"
                    );


                console.log(
                    "Status:",
                    response.status
                );


                if (!response.ok) {

                    document.getElementById(
                        "message"
                    ).innerText =
                        "Failed to load assets. "
                        + "Status: "
                        + response.status;

                    return;

                }


                const assets =
                    await response.json();


                console.log(
                    "Available Assets:",
                    assets
                );


                const table =
                    document.getElementById(
                        "assetTable"
                    );


                table.innerHTML = "";


                if (
                    assets == null ||
                    assets.length === 0
                ) {

                    table.innerHTML =
                        "<tr>" +
                        "<td colspan='5' class='empty-cell'>" +
                        "No available assets" +
                        "</td>" +
                        "</tr>";

                    return;

                }


                assets.forEach(
                    function(asset) {

                        const row =
                            document.createElement(
                                "tr"
                            );


                        // ID

                        const idCell =
                            document.createElement(
                                "td"
                            );

                        idCell.innerText =
                            asset.id;


                        // Asset Code

                        const codeCell =
                            document.createElement(
                                "td"
                            );

                        codeCell.innerText =
                            asset.assetCode;


                        // Name

                        const nameCell =
                            document.createElement(
                                "td"
                            );

                        nameCell.innerText =
                            asset.name;


                        // Category

                        const categoryCell =
                            document.createElement(
                                "td"
                            );

                        categoryCell.innerText =
                            asset.category;


                        // Action

                        const actionCell =
                            document.createElement(
                                "td"
                            );


                        const requestButton =
                            document.createElement(
                                "button"
                            );


                        requestButton.innerText =
                            "Request";


                        requestButton.className =
                            "btn btn-primary btn-small";


                        requestButton.onclick =
                            function() {

                                window.location.href =
                                    "/employee/requestasset/"
                                    + asset.id;

                            };


                        actionCell.appendChild(
                            requestButton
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


        loadAvailableAssets();

    </script>

</body>

</html>