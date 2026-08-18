<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Company Admin Dashboard</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="dashboard">

        <!-- Header -->

        <header class="dashboard-header">

            <div>

                <h1>Company Admin Dashboard</h1>

                <p>
                    Manage your company's assets and requests
                </p>

            </div>

            <form action="/logout" method="post">

                <button
                    type="submit"
                    class="btn btn-danger">

                    Logout

                </button>

            </form>

        </header>


        <!-- Profile -->

        <section class="profile-card">

            <div class="profile-avatar">
                CA
            </div>

            <div class="profile-info">

                <h2>
                    Welcome,
                    <span id="adminName">
                        Loading...
                    </span>
                </h2>

                <div class="profile-details">

                    <span>
                        <strong>Email:</strong>
                        <span id="adminEmail">
                            Loading...
                        </span>
                    </span>

                    <span>
                        <strong>Role:</strong>
                        <span id="adminRole">
                            Loading...
                        </span>
                    </span>

                </div>

            </div>

        </section>


        <!-- Asset Management -->

        <section class="dashboard-section">

            <h2>Asset Management</h2>

            <p class="section-description">
                Manage the assets belonging to your company.
            </p>


            <div class="dashboard-grid">


                <!-- Add Asset -->

                <div class="dashboard-card">

                    <div class="card-icon">
                        +
                    </div>

                    <h3>Add Asset</h3>

                    <p>
                        Register a new asset for your company.
                    </p>

                    <form action="/companyAdmin/asset">

                        <button
                            type="submit"
                            class="btn btn-primary">

                            Add Asset

                        </button>

                    </form>

                </div>


                <!-- View Assets -->

                <div class="dashboard-card">

                    <div class="card-icon">
                        A
                    </div>

                    <h3>My Assets</h3>

                    <p>
                        View and manage all your company's assets.
                    </p>

                    <form action="/companyAdmin/asset/view">

                        <button
                            type="submit"
                            class="btn btn-primary">

                            View Assets

                        </button>

                    </form>

                </div>


                <!-- Requests -->

                <div class="dashboard-card">

                    <div class="card-icon">
                        R
                    </div>

                    <h3>Asset Requests</h3>

                    <p>
                        Review employee asset requests and
                        approve or reject them.
                    </p>

                    <form action="/companyAdmin/request/view">

                        <button
                            type="submit"
                            class="btn btn-primary">

                            View Requests

                        </button>

                    </form>

                </div>


            </div>

        </section>


        <p
            id="message"
            class="error-message">
        </p>

    </div>


    <script>

        async function loadUser() {

            try {

                const response =
                    await fetch("/me");


                if (!response.ok) {

                    document.getElementById("message").innerText =
                        "Unable to load user information.";

                    return;
                }


                const user =
                    await response.json();


                console.log(
                    "Logged-in user:",
                    user
                );


                document.getElementById("adminName").innerText =
                    user.name;

                document.getElementById("adminEmail").innerText =
                    user.email;

                document.getElementById("adminRole").innerText =
                    user.role;


            } catch (error) {

                console.error(
                    "Error:",
                    error
                );


                document.getElementById("message").innerText =
                    "Something went wrong.";

            }

        }


        loadUser();

    </script>

</body>

</html>