<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Update Company</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>Update Company</h1>

                <p>
                    Update company information
                </p>

            </div>

            <form action="/admin/allcompany">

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
                        rows="5"
                        placeholder="Enter company address"
                        required></textarea>

                </div>


                <!-- Submit -->

                <button
                    type="submit"
                    class="btn btn-primary btn-full">

                    Update Company

                </button>

            </form>


            <p
                id="message"
                class="form-message">
            </p>

        </div>

    </div>


    <script>

        // Get ID from URL

        const parts =
            window.location.pathname.split("/");


        const companyId =
            parts[parts.length - 1];


        console.log(
            "Company ID:",
            companyId
        );


        // Load existing company

        async function loadCompany() {

            try {

                const response =
                    await fetch(
                        "/admin/company/"
                        + companyId
                    );


                if (!response.ok) {

                    document.getElementById(
                        "message"
                    ).className =
                        "form-message error-message";

                    document.getElementById(
                        "message"
                    ).innerText =
                        "Failed to load company.";

                    return;

                }


                const company =
                    await response.json();


                document.getElementById(
                    "name"
                ).value =
                    company.name;


                document.getElementById(
                    "address"
                ).value =
                    company.address;


            } catch (error) {

                console.error(error);


                document.getElementById(
                    "message"
                ).className =
                    "form-message error-message";


                document.getElementById(
                    "message"
                ).innerText =
                    "Something went wrong.";

            }

        }


        // Update company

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


                try {

                    const response =
                        await fetch(
                            "/admin/company/update/"
                            + companyId,
                            {

                                method: "PUT",

                                headers: {
                                    "Content-Type":
                                        "application/json"
                                },

                                body:
                                    JSON.stringify(
                                        company
                                    )

                            }
                        );


                    const result =
                        await response.text();


                    if (response.ok) {

                        alert(
                            "Company updated successfully."
                        );


                        window.location.href =
                            "/admin/allcompany";


                    } else {

                        message.className =
                            "form-message error-message";


                        message.innerText =
                            result ||
                            "Failed to update company.";

                    }


                } catch (error) {

                    console.error(error);


                    message.className =
                        "form-message error-message";


                    message.innerText =
                        "Something went wrong. "
                        + error.message;

                }

            }
        );


        loadCompany();

    </script>

</body>

</html>