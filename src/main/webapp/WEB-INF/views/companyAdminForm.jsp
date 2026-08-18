<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Add Company Admin</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>Add Company Admin</h1>

                <p>
                    Create a new administrator for a company
                </p>

            </div>

            <form action="/admin">

                <button
                    type="submit"
                    class="btn btn-secondary">

                    Back to Dashboard

                </button>

            </form>

        </div>


        <!-- Form -->

        <div class="form-card">

            <form id="adminForm">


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
                        placeholder="Enter email address"
                        required>

                </div>


                <!-- Password -->

                <div class="form-group">

                    <label for="password">
                        Password
                    </label>

                    <input
                        type="password"
                        id="password"
                        placeholder="Create password"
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
                        Company Name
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

                    Add Company Admin

                </button>

            </form>


            <p
                id="message"
                class="form-message">
            </p>

        </div>

    </div>


    <script>

        document.getElementById("adminForm")
            .addEventListener(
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

                        password:
                            document.getElementById(
                                "password"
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


                    console.log(
                        "Sending:",
                        admin
                    );


                    try {

                        const response =
                            await fetch(
                                "/admin/addcompanyadmin",
                                {

                                    method: "POST",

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

                            message.className =
                                "form-message success-message";

                            message.innerText =
                                result;

                            document
                                .getElementById(
                                    "adminForm"
                                )
                                .reset();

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

    </script>

</body>

</html>