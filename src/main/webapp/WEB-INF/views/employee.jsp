<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Employee Dashboard</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="dashboard">

        <!-- Header -->

        <header class="dashboard-header">

            <div>

                <h1>Employee Dashboard</h1>

                <p>
                    View, request and manage your company assets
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


        <!-- Employee Profile -->

        <section class="profile-card">

            <div class="profile-avatar">
                E
            </div>

            <div class="profile-info">

                <h2>

                    Welcome,
                    
                    <span id="employeeName">
                        Loading...
                    </span>

                </h2>


                <div class="profile-details">

                    <span>

                        <strong>Email:</strong>

                        <span id="employeeEmail">
                            Loading...
                        </span>

                    </span>


                    <span>

                        <strong>Role:</strong>

                        <span id="employeeRole">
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
                Find available assets, track your requests and
                manage your assigned assets.
            </p>


            <div class="dashboard-grid">


                <!-- Available Assets -->

                <div class="dashboard-card">

                    <div class="card-icon">
                        A
                    </div>

                    <h3>
                        Available Assets
                    </h3>

                    <p>
                        View assets available in your company
                        and request the ones you need.
                    </p>

                    <form action="/employee/viewall">

                        <button
                            type="submit"
                            class="btn btn-primary">

                            View Available Assets

                        </button>

                    </form>

                </div>


                <!-- Requested Assets -->

                <div class="dashboard-card">

                    <div class="card-icon">
                        R
                    </div>

                    <h3>
                        My Requests
                    </h3>

                    <p>
                        Track the status of your asset requests.
                    </p>

                    <form action="/employee/view/requested">

                        <button
                            type="submit"
                            class="btn btn-primary">

                            View Requests

                        </button>

                    </form>

                </div>


                <!-- My Assets -->

                <div class="dashboard-card">

                    <div class="card-icon">
                        M
                    </div>

                    <h3>
                        My Assets
                    </h3>

                    <p>
                        View the assets currently assigned to you
                        and return them when needed.
                    </p>

                    <form action="/employee/view/myAssets">

                        <button
                            type="submit"
                            class="btn btn-primary">

                            View My Assets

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

                    document.getElementById(
                        "message"
                    ).innerText =
                        "Unable to load user information.";

                    return;

                }


                const user =
                    await response.json();


                console.log(
                    "Logged-in user:",
                    user
                );


                document.getElementById(
                    "employeeName"
                ).innerText =
                    user.name;


                document.getElementById(
                    "employeeEmail"
                ).innerText =
                    user.email;


                document.getElementById(
                    "employeeRole"
                ).innerText =
                    user.role;


            } catch (error) {

                console.error(
                    "Error:",
                    error
                );


                document.getElementById(
                    "message"
                ).innerText =
                    "Something went wrong.";

            }

        }


        loadUser();

    </script>

</body>

</html>