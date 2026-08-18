<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Request Asset</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>Request Asset</h1>

                <p>
                    Submit a request for this asset
                </p>

            </div>

            <form action="/employee/viewall">

                <button
                    type="submit"
                    class="btn btn-secondary">

                    Cancel

                </button>

            </form>

        </div>


        <!-- Main Card -->

        <div class="form-card request-card">


            <!-- Asset Details -->

            <h2 class="card-section-title">
                Asset Details
            </h2>


            <div class="asset-details">


                <div class="asset-detail">

                    <span class="detail-label">
                        Asset Code
                    </span>

                    <span
                        id="assetCode"
                        class="detail-value">
                        Loading...
                    </span>

                </div>


                <div class="asset-detail">

                    <span class="detail-label">
                        Asset Name
                    </span>

                    <span
                        id="assetName"
                        class="detail-value">
                        Loading...
                    </span>

                </div>


                <div class="asset-detail">

                    <span class="detail-label">
                        Category
                    </span>

                    <span
                        id="category"
                        class="detail-value">
                        Loading...
                    </span>

                </div>


                <div class="asset-detail">

                    <span class="detail-label">
                        Brand
                    </span>

                    <span
                        id="brand"
                        class="detail-value">
                        Loading...
                    </span>

                </div>


                <div class="asset-detail">

                    <span class="detail-label">
                        Model
                    </span>

                    <span
                        id="model"
                        class="detail-value">
                        Loading...
                    </span>

                </div>


            </div>


            <!-- Reason -->

            <h2 class="card-section-title reason-title">
                Request Reason
            </h2>


            <form id="requestForm">

                <div class="form-group">

                    <label for="reason">
                        Why do you need this asset?
                    </label>

                    <textarea
                        id="reason"
                        rows="6"
                        maxlength="500"
                        placeholder="Explain why you need this asset..."
                        required></textarea>

                    <div class="character-info">
                        Maximum 500 characters
                    </div>

                </div>


                <button
                    type="submit"
                    class="btn btn-primary btn-full">

                    Submit Request

                </button>

            </form>


            <p
                id="message"
                class="form-message">
            </p>


        </div>

    </div>


    <script>

        // Get asset ID from URL

        const parts =
            window.location.pathname.split("/");


        const assetId =
            parts[parts.length - 1];


        console.log(
            "Asset ID:",
            assetId
        );


        // Load asset details

        async function loadAsset() {

            try {

                const response =
                    await fetch(
                        "/employee/asset/request/details/"
                        + assetId
                    );


                if (!response.ok) {

                    document.getElementById(
                        "message"
                    ).innerText =
                        "Failed to load asset.";

                    return;

                }


                const asset =
                    await response.json();


                console.log(
                    "Asset:",
                    asset
                );


                document.getElementById(
                    "assetCode"
                ).innerText =
                    asset.assetCode;


                document.getElementById(
                    "assetName"
                ).innerText =
                    asset.name;


                document.getElementById(
                    "category"
                ).innerText =
                    asset.category;


                document.getElementById(
                    "brand"
                ).innerText =
                    asset.brand;


                document.getElementById(
                    "model"
                ).innerText =
                    asset.model;


            } catch (error) {

                console.error(error);


                document.getElementById(
                    "message"
                ).innerText =
                    "Something went wrong.";

            }

        }


        // Submit request

        document.getElementById(
            "requestForm"
        ).addEventListener(
            "submit",
            async function(event) {

                event.preventDefault();


                const request = {

                    reason:
                        document.getElementById(
                            "reason"
                        ).value

                };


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
                            "/employee/asset/request/"
                            + assetId,
                            {

                                method: "POST",

                                headers: {
                                    "Content-Type":
                                        "application/json"
                                },

                                body:
                                    JSON.stringify(
                                        request
                                    )

                            }
                        );


                    const result =
                        await response.text();


                    if (response.ok) {

                        alert(
                            "Asset request submitted successfully."
                        );


                        window.location.href =
                            "/employee/view/requested";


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
                        "Something went wrong. "
                        + error.message;

                }

            }
        );


        loadAsset();

    </script>

</body>

</html>