<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Add Company</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>Add Company</h1>

                <p>
                    Register a new company in the system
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


        <!-- Company Form -->

        <div class="form-card">

            <form id="companyForm">


                <!-- Company Name -->

                <div class="form-group">

                    <label for="name">
                        Company Name
                    </label>

                    <input
                        type="text"
                        id="name"
                        placeholder="Enter company name"
                        required>

                </div>


                <!-- Company Address -->

                <div class="form-group">

                    <label for="address">
                        Company Address
                    </label>

                    <textarea
                        id="address"
                        rows="4"
                        placeholder="Enter company address"
                        required></textarea>

                </div>


                <!-- Submit -->

                <button
                    type="submit"
                    class="btn btn-primary btn-full">

                    Add Company

                </button>

            </form>


            <p
                id="message"
                class="form-message">
            </p>

        </div>

    </div>


    <script>

        document.getElementById("companyForm")
            .addEventListener(
                "submit",
                async function(event) {

                    event.preventDefault();


                    const message =
                        document.getElementById(
                            "message"
                        );

                    message.innerText = "";


                    const company = {

                        name:
                            document.getElementById(
                                "name"
                            ).value,

                        address:
                            document.getElementById(
                                "address"
                            ).value

                    };


                    console.log(
                        "Sending JSON:",
                        company
                    );


                    try {

                        const response =
                            await fetch(
                                "/admin/addcompany",
                                {

                                    method: "POST",

                                    headers: {
                                        "Content-Type":
                                            "application/json"
                                    },

                                    body:
                                        JSON.stringify(company)

                                }
                            );


                        const result =
                            await response.text();


                        if (response.ok) {

                            message.className =
                                "form-message success-message";

                            message.innerText =
                                result ||
                                "Company added successfully.";

                            document
                                .getElementById(
                                    "companyForm"
                                )
                                .reset();

                        } else {

                            message.className =
                                "form-message error-message";

                            message.innerText =
                                result ||
                                "Failed to add company.";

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