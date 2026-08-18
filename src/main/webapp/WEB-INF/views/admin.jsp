<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Admin Dashboard</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="dashboard">

        <!-- Header -->

        <header class="dashboard-header">

            <div>
                <h1>Admin Dashboard</h1>

                <p>
                    Manage companies and company administrators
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


        <!-- Admin Information -->

        <section class="profile-card">

            <div class="profile-avatar">
                A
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


        <!-- Management -->

        <section class="dashboard-section">

            <h2>Company Management</h2>

            <p class="section-description">
                Manage companies and their administrators.
            </p>


            <div class="dashboard-grid">


                <!-- Add Company -->

                <div class="dashboard-card">

                    <div class="card-icon">
                        +
                    </div>

                    <h3>Add Company</h3>

                    <p>
                        Register a new company in the system.
                    </p>

                    <form action="/admin/company">

                        <button
                            type="submit"
                            class="btn btn-primary">

                            Add Company

                        </button>

                    </form>

                </div>


                <!-- Add Company Admin -->

                <div class="dashboard-card">

                    <div class="card-icon">
                        +
                    </div>

                    <h3>Add Company Admin</h3>

                    <p>
                        Create an administrator for a company.
                    </p>

                    <form action="/admin/companyAdmin">

                        <button
                            type="submit"
                            class="btn btn-primary">

                            Add Company Admin

                        </button>

                    </form>

                </div>


                <!-- All Companies -->

                <div class="dashboard-card">

                    <div class="card-icon">
                        C
                    </div>

                    <h3>All Companies</h3>

                    <p>
                        View and manage all registered companies.
                    </p>

                    <form action="/admin/allcompany">

                        <button
                            type="submit"
                            class="btn btn-primary">

                            View Companies

                        </button>

                    </form>

                </div>


                <!-- All Company Admins -->

                <div class="dashboard-card">

                    <div class="card-icon">
                        U
                    </div>

                    <h3>Company Admins</h3>

                    <p>
                        View and manage company administrators.
                    </p>

                    <form action="/admin/companyadmins">

                        <button
                            type="submit"
                            class="btn btn-primary">

                            View Admins

                        </button>

                    </form>

                </div>


            </div>

        </section>


        <p id="message" class="error-message"></p>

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