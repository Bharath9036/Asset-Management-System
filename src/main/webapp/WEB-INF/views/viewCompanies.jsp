<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>All Companies</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>All Companies</h1>

                <p>
                    View and manage registered companies
                </p>

            </div>

            <form action="/admin">

                <button
                    type="submit"
                    class="btn btn-secondary">

                    Back to Admin

                </button>

            </form>

        </div>


        <!-- Companies Table -->

        <div class="table-card">

            <table class="data-table">

                <thead>

                    <tr>

                        <th>ID</th>

                        <th>Company Name</th>

                        <th>Address</th>

                        <th>Actions</th>

                    </tr>

                </thead>


                <tbody id="companyTable">

                    <tr>

                        <td
                            colspan="4"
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

        async function loadCompanies() {

            try {

                const response =
                    await fetch(
                        "/admin/companies"
                    );


                if (!response.ok) {

                    document.getElementById(
                        "message"
                    ).innerText =
                        "Failed to load companies.";

                    return;

                }


                const companies =
                    await response.json();


                console.log(
                    "Companies received:",
                    companies
                );


                const table =
                    document.getElementById(
                        "companyTable"
                    );


                table.innerHTML = "";


                if (
                    companies == null ||
                    companies.length === 0
                ) {

                    table.innerHTML =
                        "<tr>" +
                        "<td colspan='4' class='empty-cell'>" +
                        "No companies found" +
                        "</td>" +
                        "</tr>";

                    return;

                }


                companies.forEach(
                    function(company) {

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
                            company.id;


                        // Company Name

                        const nameCell =
                            document.createElement(
                                "td"
                            );

                        nameCell.innerText =
                            company.name;


                        // Address

                        const addressCell =
                            document.createElement(
                                "td"
                            );

                        addressCell.innerText =
                            company.address;


                        // Actions

                        const actionCell =
                            document.createElement(
                                "td"
                            );


                        // Update button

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

                                updateCompany(
                                    company.id
                                );

                            };


                        // Delete button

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

                                deleteCompany(
                                    company.id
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
                            nameCell
                        );

                        row.appendChild(
                            addressCell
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


        // Delete company

        async function deleteCompany(id) {

            const confirmDelete =
                confirm(
                    "Are you sure you want to delete this company?"
                );


            if (!confirmDelete) {

                return;

            }


            try {

                const response =
                    await fetch(
                        "/admin/company/delete/"
                        + id,
                        {

                            method: "DELETE"

                        }
                    );


                const result =
                    await response.text();


                if (response.ok) {

                    alert(
                        "Company deleted successfully."
                    );


                    loadCompanies();

                } else {

                    alert(
                        result ||
                        "Failed to delete company."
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


        // Update company

        function updateCompany(id) {

            window.location.href =
                "/admin/updatePage/"
                + id;

        }


        loadCompanies();

    </script>

</body>

</html>