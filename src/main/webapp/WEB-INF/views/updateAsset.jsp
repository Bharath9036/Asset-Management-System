<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Update Asset</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>Update Asset</h1>

                <p>
                    Update asset information
                </p>

            </div>

            <form action="/companyAdmin/asset/view">

                <button
                    type="submit"
                    class="btn btn-secondary">

                    Back

                </button>

            </form>

        </div>


        <!-- Status Message -->

        <p
            id="statusMessage"
            class="status-warning">
        </p>


        <!-- Update Form -->

        <div class="form-card">

            <form id="updateAssetForm">


                <!-- Asset Code -->

                <div class="form-group">

                    <label for="assetCode">
                        Asset Code
                    </label>

                    <input
                        type="text"
                        id="assetCode"
                        placeholder="Enter asset code"
                        required>

                </div>


                <!-- Asset Name -->

                <div class="form-group">

                    <label for="name">
                        Asset Name
                    </label>

                    <input
                        type="text"
                        id="name"
                        placeholder="Enter asset name"
                        required>

                </div>


                <!-- Category -->

                <div class="form-group">

                    <label for="category">
                        Category
                    </label>

                    <select
                        id="category"
                        required>

                        <option value="">
                            Select Category
                        </option>

                        <option value="LAPTOP">
                            Laptop
                        </option>

                        <option value="MONITOR">
                            Monitor
                        </option>

                        <option value="MOBILE">
                            Mobile
                        </option>

                        <option value="KEYBOARD">
                            Keyboard
                        </option>

                        <option value="MOUSE">
                            Mouse
                        </option>

                        <option value="HEADSET">
                            Headset
                        </option>

                        <option value="PROJECTOR">
                            Projector
                        </option>

                        <option value="PRINTER">
                            Printer
                        </option>

                    </select>

                </div>


                <!-- Brand -->

                <div class="form-group">

                    <label for="brand">
                        Brand
                    </label>

                    <input
                        type="text"
                        id="brand"
                        placeholder="Enter brand"
                        required>

                </div>


                <!-- Model -->

                <div class="form-group">

                    <label for="model">
                        Model
                    </label>

                    <input
                        type="text"
                        id="model"
                        placeholder="Enter model"
                        required>

                </div>


                <!-- Purchase Date -->

                <div class="form-group">

                    <label for="purchaseDate">
                        Purchase Date
                    </label>

                    <input
                        type="date"
                        id="purchaseDate"
                        required>

                </div>


                <!-- Status -->

                <div class="form-group">

                    <label for="status">
                        Status
                    </label>

                    <select
                        id="status"
                        required>

                        <option value="">
                            Select Status
                        </option>

                        <option value="AVAILABLE">
                            Available
                        </option>

                        <option value="MAINTENANCE">
                            Maintenance
                        </option>

                        <option value="RETIRED">
                            Retired
                        </option>

                    </select>

                </div>


                <!-- Update Button -->

                <button
                    type="submit"
                    id="updateButton"
                    class="btn btn-primary btn-full">

                    Update Asset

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


        // Load existing asset

        async function loadAsset() {

            try {

                const response =
                    await fetch(
                        "/companyAdmin/asset/"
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


                // Fill existing asset details

                document.getElementById(
                    "assetCode"
                ).value =
                    asset.assetCode;


                document.getElementById(
                    "name"
                ).value =
                    asset.name;


                document.getElementById(
                    "category"
                ).value =
                    asset.category;


                document.getElementById(
                    "brand"
                ).value =
                    asset.brand;


                document.getElementById(
                    "model"
                ).value =
                    asset.model;


                document.getElementById(
                    "purchaseDate"
                ).value =
                    asset.purchaseDate;


                // Check if asset is assigned

                if (
                    asset.status === "ASSIGNED"
                ) {

                    const statusMessage =
                        document.getElementById(
                            "statusMessage"
                        );


                    statusMessage.innerText =
                        "This asset is currently ASSIGNED and cannot be updated.";


                    statusMessage.className =
                        "status-warning";


                    const inputs =
                        document.querySelectorAll(
                            "#updateAssetForm input, " +
                            "#updateAssetForm select, " +
                            "#updateAssetForm button"
                        );


                    inputs.forEach(
                        function(element) {

                            element.disabled =
                                true;

                        }
                    );


                    return;

                }


                // Set status for editable asset

                document.getElementById(
                    "status"
                ).value =
                    asset.status;


            } catch (error) {

                console.error(error);


                document.getElementById(
                    "message"
                ).innerText =
                    "Something went wrong.";

            }

        }


        // Update asset

        document.getElementById(
            "updateAssetForm"
        ).addEventListener(
            "submit",
            async function(event) {

                event.preventDefault();


                const asset = {

                    assetCode:
                        document.getElementById(
                            "assetCode"
                        ).value,

                    name:
                        document.getElementById(
                            "name"
                        ).value,

                    category:
                        document.getElementById(
                            "category"
                        ).value,

                    brand:
                        document.getElementById(
                            "brand"
                        ).value,

                    model:
                        document.getElementById(
                            "model"
                        ).value,

                    purchaseDate:
                        document.getElementById(
                            "purchaseDate"
                        ).value,

                    status:
                        document.getElementById(
                            "status"
                        ).value

                };


                console.log(
                    "Updating asset:",
                    asset
                );


                const message =
                    document.getElementById(
                        "message"
                    );


                try {

                    const response =
                        await fetch(
                            "/companyAdmin/asset/update/"
                            + assetId,
                            {

                                method: "PUT",

                                headers: {
                                    "Content-Type":
                                        "application/json"
                                },

                                body:
                                    JSON.stringify(
                                        asset
                                    )

                            }
                        );


                    const result =
                        await response.text();


                    if (response.ok) {

                        alert(
                            "Asset updated successfully."
                        );


                        window.location.href =
                            "/companyAdmin/asset/view";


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