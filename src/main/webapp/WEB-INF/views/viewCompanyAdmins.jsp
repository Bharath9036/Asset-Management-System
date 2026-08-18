<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>All Company Admins</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>All Company Admins</h1>

                <p>
                    View and manage company administrators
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


        <!-- Company Admins Table -->

        <div class="table-card">

            <table class="data-table">

                <thead>

                    <tr>

                        <th>ID</th>

                        <th>Name</th>

                        <th>Email</th>

                        <th>Phone</th>

                        <th>Department</th>

                        <th>Company</th>

                        <th>Actions</th>

                    </tr>

                </thead>


                <tbody id="adminTable">

                    <tr>

                        <td
                            colspan="7"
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

        async function loadCompanyAdmins() {

            try {

                const response =
                    await fetch(
                        "/admin/companyAdmins/all"
                    );


                console.log(
                    "Status:",
                    response.status
                );


                if (!response.ok) {

                    document.getElementById(
                        "message"
                    ).innerText =
                        "Failed to load company admins. Status: "
                        + response.status;

                    return;

                }


                const admins =
                    await response.json();


                console.log(
                    "Company Admins:",
                    admins
                );


                const table =
                    document.getElementById(
                        "adminTable"
                    );


                table.innerHTML = "";


                if (
                    admins == null ||
                    admins.length === 0
                ) {

                    table.innerHTML =
                        "<tr>" +
                        "<td colspan='7' class='empty-cell'>" +
                        "No company admins found" +
                        "</td>" +
                        "</tr>";

                    return;

                }


                admins.forEach(
                    function(admin) {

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
                            admin.id;


                        // Name

                        const nameCell =
                            document.createElement(
                                "td"
                            );

                        nameCell.innerText =
                            admin.fullName;


                        // Email

                        const emailCell =
                            document.createElement(
                                "td"
                            );

                        emailCell.innerText =
                            admin.email;


                        // Phone

                        const phoneCell =
                            document.createElement(
                                "td"
                            );

                        phoneCell.innerText =
                            admin.phoneNumber;


                        // Department

                        const departmentCell =
                            document.createElement(
                                "td"
                            );

                        departmentCell.innerText =
                            admin.department;


                        // Company

                        const companyCell =
                            document.createElement(
                                "td"
                            );


                        if (
                            admin.company != null
                        ) {

                            companyCell.innerText =
                                admin.company.name;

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
                                    "/admin/updatecompanyadmin/"
                                    + admin.id;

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

                                deleteCompanyAdmin(
                                    admin.id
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
                            emailCell
                        );

                        row.appendChild(
                            phoneCell
                        );

                        row.appendChild(
                            departmentCell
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
                    error
                );


                document.getElementById(
                    "message"
                ).innerText =
                    "Something went wrong. "
                    + error.message;

            }

        }


        // Delete Company Admin

        async function deleteCompanyAdmin(id) {

            const confirmDelete =
                confirm(
                    "Are you sure you want to delete this company admin?"
                );


            if (!confirmDelete) {

                return;

            }


            try {

                const response =
                    await fetch(
                        "/admin/companyAdmin/delete/"
                        + id,
                        {

                            method: "DELETE"

                        }
                    );


                const result =
                    await response.text();


                if (response.ok) {

                    alert(
                        "Company admin deleted successfully."
                    );


                    loadCompanyAdmins();

                } else {

                    alert(
                        result ||
                        "Failed to delete company admin."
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


        loadCompanyAdmins();

    </script>

</body>

</html>