<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>My Company Assets</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>My Company Assets</h1>

                <p>
                    View and manage assets belonging to your company
                </p>

            </div>

            <form action="/companyAdmin">

                <button
                    type="submit"
                    class="btn btn-secondary">

                    Back to Dashboard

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

                        <th>Brand</th>

                        <th>Model</th>

                        <th>Purchase Date</th>

                        <th>Status</th>

                        <th>Company</th>

                        <th>Actions</th>

                    </tr>

                </thead>


                <tbody id="assetTable">

                    <tr>

                        <td
                            colspan="10"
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

        async function loadAssets() {

            try {

                const response =
                    await fetch(
                        "/companyAdmin/assets"
                    );


                console.log(
                    "Status:",
                    response.status
                );


                if (!response.ok) {

                    document.getElementById(
                        "message"
                    ).innerText =
                        "Failed to load assets. Status: "
                        + response.status;

                    return;

                }


                const assets =
                    await response.json();


                console.log(
                    "Assets received:",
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
                        "<td colspan='10' class='empty-cell'>" +
                        "No assets found" +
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


                        // Brand

                        const brandCell =
                            document.createElement(
                                "td"
                            );

                        brandCell.innerText =
                            asset.brand;


                        // Model

                        const modelCell =
                            document.createElement(
                                "td"
                            );

                        modelCell.innerText =
                            asset.model;


                        // Purchase Date

                        const purchaseDateCell =
                            document.createElement(
                                "td"
                            );

                        purchaseDateCell.innerText =
                            asset.purchaseDate;


                        // Status

                        const statusCell =
                            document.createElement(
                                "td"
                            );

                        statusCell.innerText =
                            asset.status;


                        // Company

                        const companyCell =
                            document.createElement(
                                "td"
                            );


                        if (
                            asset.company != null
                        ) {

                            companyCell.innerText =
                                asset.company.name;

                        } else {

                            companyCell.innerText =
                                "N/A";

                        }


                        // Actions

                        const actionCell =
                            document.createElement(
                                "td"
                            );


                        // Update

                        const updateButton =
                            document.createElement(
                                "button"
                            );


                        updateButton.innerText =
                            "Update";


                        updateButton.className =
                            "btn btn-primary btn-small";


                        updateButton.onclick =
                            function() {

                                window.location.href =
                                    "/companyAdmin/updateasset/"
                                    + asset.id;

                            };


                        // Delete

                        const deleteButton =
                            document.createElement(
                                "button"
                            );


                        deleteButton.innerText =
                            "Delete";


                        deleteButton.className =
                            "btn btn-danger btn-small";


                        deleteButton.onclick =
                            function() {

                                deleteAsset(
                                    asset.id
                                );

                            };


                        actionCell.appendChild(
                            updateButton
                        );


                        actionCell.appendChild(
                            document.createTextNode(
                                " "
                            )
                        );


                        actionCell.appendChild(
                            deleteButton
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
                            purchaseDateCell
                        );

                        row.appendChild(
                            statusCell
                        );

                        row.appendChild(
                            companyCell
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
                    "Error:",
                    error
                );


                document.getElementById(
                    "message"
                ).innerText =
                    "Something went wrong. "
                    + error.message;

            }

        }


        // Delete asset

        async function deleteAsset(id) {

            const confirmDelete =
                confirm(
                    "Are you sure you want to delete this asset?"
                );


            if (!confirmDelete) {

                return;

            }


            try {

                const response =
                    await fetch(
                        "/companyAdmin/asset/delete/"
                        + id,
                        {

                            method: "DELETE"

                        }
                    );


                const result =
                    await response.text();


                if (response.ok) {

                    alert(
                        "Asset deleted successfully."
                    );


                    loadAssets();

                } else {

                    alert(
                        result
                    );

                }


            } catch (error) {

                console.error(error);


                alert(
                    "Something went wrong."
                );

            }

        }


        loadAssets();

    </script>

</body>

</html>