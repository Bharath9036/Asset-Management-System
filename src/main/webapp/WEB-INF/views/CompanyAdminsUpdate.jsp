<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Update Company Admin</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>Update Company Admin</h1>

                <p>
                    Update company administrator information
                </p>

            </div>

            <form action="/admin/companyadmins">

                <button
                    type="submit"
                    class="btn btn-secondary">

                    Back

                </button>

            </form>

        </div>


        <!-- Form -->

        <div class="form-card">

            <form id="updateForm">


                <!-- Full Name -->

                <div class="form-group">

                    <label for="fullName">
                        Full Name
                    </label>

                    <input
                        type="text"
                        id="fullName"
                        placeholder="Enter full name"
                        required>

                </div>


                <!-- Email -->

                <div class="form-group">

                    <label for="email">
                        Email
                    </label>

                    <input
                        type="email"
                        id="email"
                        placeholder="Enter email"
                        required>

                </div>


                <!-- Phone -->

                <div class="form-group">

                    <label for="phoneNumber">
                        Phone Number
                    </label>

                    <input
                        type="tel"
                        id="phoneNumber"
                        placeholder="Enter phone number"
                        required>

                </div>


                <!-- Department -->

                <div class="form-group">

                    <label for="department">
                        Department
                    </label>

                    <input
                        type="text"
                        id="department"
                        placeholder="Enter department"
                        required>

                </div>


                <!-- Company -->

                <div class="form-group">

                    <label for="companyName">
                        Company
                    </label>

                    <input
                        type="text"
                        id="companyName"
                        placeholder="Enter company name"
                        required>

                </div>


                <!-- Submit -->

                <button
                    type="submit"
                    class="btn btn-primary btn-full">

                    Update Company Admin

                </button>

            </form>


            <p
                id="message"
                class="form-message">
            </p>

        </div>

    </div>


    <script>

        // Get admin ID from URL

        const parts =
            window.location.pathname.split("/");

        const adminId =
            parts[parts.length - 1];

        console.log(
            "Company Admin ID:",
            adminId
        );


        // Load existing company admin

        async function loadCompanyAdmin() {

            try {

                const response =
                    await fetch(
                        "/admin/companyAdmin/"
                        + adminId
                    );


                if (!response.ok) {

                    document.getElementById(
                        "message"
                    ).innerText =
                        "Failed to load company admin.";

                    return;
                }


                const admin =
                    await response.json();


                console.log(
                    "Company Admin:",
                    admin
                );


                document.getElementById(
                    "fullName"
                ).value =
                    admin.fullName;


                document.getElementById(
                    "email"
                ).value =
                    admin.email;


                document.getElementById(
                    "phoneNumber"
                ).value =
                    admin.phoneNumber;


                document.getElementById(
                    "department"
                ).value =
                    admin.department;


                if (admin.company != null) {

                    document.getElementById(
                        "companyName"
                    ).value =
                        admin.company.name;

                }

            } catch (error) {

                console.error(error);

                document.getElementById(
                    "message"
                ).innerText =
                    "Something went wrong.";

            }

        }


        // Update company admin

        document.getElementById(
            "updateForm"
        ).addEventListener(
            "submit",
            async function(event) {

                event.preventDefault();


                const message =
                    document.getElementById(
                        "message"
                    );

                message.innerText = "";


                const admin = {

                    fullName:
                        document.getElementById(
                            "fullName"
                        ).value,

                    email:
                        document.getElementById(
                            "email"
                        ).value,

                    phoneNumber:
                        document.getElementById(
                            "phoneNumber"
                        ).value,

                    department:
                        document.getElementById(
                            "department"
                        ).value,

                    companyName:
                        document.getElementById(
                            "companyName"
                        ).value

                };


                try {

                    const response =
                        await fetch(
                            "/admin/companyAdmin/update/"
                            + adminId,
                            {

                                method: "PUT",

                                headers: {
                                    "Content-Type":
                                        "application/json"
                                },

                                body:
                                    JSON.stringify(admin)

                            }
                        );


                    const result =
                        await response.text();


                    if (response.ok) {

                        alert(
                            "Company admin updated successfully."
                        );

                        window.location.href =
                            "/admin/companyadmins";

                    } else {

                        message.className =
                            "form-message error-message";

                        message.innerText =
                            result;

                    }

                } catch (error) {

                    console.error(error);

                    message.className =
                        "form-message error-message";

                    message.innerText =
                        "Something went wrong. Please try again.";

                }

            }
        );


        loadCompanyAdmin();

    </script>

</body>

</html>