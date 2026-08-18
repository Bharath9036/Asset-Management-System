<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Return Asset</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>Return Asset</h1>

                <p>
                    Provide a reason for returning the assigned asset
                </p>

            </div>

            <button
                type="button"
                class="btn btn-secondary"
                onclick="history.back()">

                Cancel

            </button>

        </div>


        <!-- Return Card -->

        <div class="form-card return-card">

            <div class="assignment-info">

                <span class="info-label">
                    Assignment ID
                </span>

                <span
                    id="assignmentId"
                    class="assignment-id">
                    Loading...
                </span>

            </div>


            <form id="returnForm">


                <div class="form-group">

                    <label for="reason">
                        Reason for returning the asset
                    </label>

                    <textarea
                        id="reason"
                        rows="6"
                        maxlength="500"
                        placeholder="Please explain why you are returning this asset..."
                        required></textarea>

                    <div class="character-info">
                        Maximum 500 characters
                    </div>

                </div>


                <button
                    type="submit"
                    class="btn btn-primary btn-full">

                    Return Asset

                </button>

            </form>


            <p
                id="message"
                class="form-message">
            </p>

        </div>

    </div>


    <script>

        // Get AssetAssignment ID from URL

        const parts =
            window.location.pathname.split("/");

        const assignmentId =
            parts[parts.length - 1];


        document.getElementById(
            "assignmentId"
        ).innerText =
            assignmentId;


        // Submit return form

        document.getElementById(
            "returnForm"
        ).onsubmit =
            async function(event) {

                event.preventDefault();


                const reason =
                    document.getElementById(
                        "reason"
                    ).value;


                const request = {

                    reason: reason

                };


                console.log(
                    "Assignment ID:",
                    assignmentId
                );

                console.log(
                    "Request:",
                    request
                );


                const message =
                    document.getElementById(
                        "message"
                    );


                message.innerText = "";


                try {

                    const response =
                        await fetch(
                            "/employee/asset/returnAsset/"
                            + assignmentId,
                            {

                                method: "PUT",

                                headers: {
                                    "Content-Type":
                                        "application/json"
                                },

                                body:
                                    JSON.stringify(request)

                            }
                        );


                    const result =
                        await response.text();


                    console.log(
                        "Status:",
                        response.status
                    );

                    console.log(
                        "Response:",
                        result
                    );


                    if (response.ok) {

                        alert(
                            "Asset returned successfully."
                        );


                        window.location.href =
                            "/employee/view/myAssets";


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
                        "Something went wrong: "
                        + error.message;

                }

            };

    </script>

</body>

</html>