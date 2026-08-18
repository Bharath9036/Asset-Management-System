<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Add Asset</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="page-container">

        <!-- Header -->

        <div class="page-header">

            <div>

                <h1>Add Asset</h1>

                <p>
                    Add a new asset to your company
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


        <!-- Form Card -->

        <div class="form-card">

            <form id="assetForm">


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

                    <select id="category" required>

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

                    <select id="status" required>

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


                <!-- Submit -->

                <button
                    type="submit"
                    class="btn btn-primary btn-full">

                    Add Asset

                </button>

            </form>


            <p
                id="message"
                class="form-message">
            </p>

        </div>

    </div>


    <script>

        document.getElementById("assetForm")
            .addEventListener(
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
                        "Sending Asset JSON:",
                        asset
                    );


                    const message =
                        document.getElementById(
                            "message"
                        );


                    message.innerText = "";


                    try {

                        const response =
                            await fetch(
                                "/companyAdmin/addasset",
                                {

                                    method: "POST",

                                    headers: {
                                        "Content-Type":
                                            "application/json"
                                    },

                                    body:
                                        JSON.stringify(asset)

                                }
                            );


                        const result =
                            await response.text();


                        if (response.ok) {

                            message.className =
                                "form-message success-message";

                            message.innerText =
                                "Asset added successfully.";

                            document
                                .getElementById("assetForm")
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