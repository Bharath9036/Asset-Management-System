<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Asset Management - Login</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="auth-container">

        <div class="auth-card">

            <h1>Asset Management</h1>

            <p class="auth-subtitle">
                Sign in to manage your assets
            </p>


            <form id="loginForm">

                <div class="form-group">

                    <label for="email">
                        Email
                    </label>

                    <input
                        type="email"
                        id="email"
                        placeholder="Enter your email"
                        required>

                </div>


                <div class="form-group">

                    <label for="password">
                        Password
                    </label>

                    <input
                        type="password"
                        id="password"
                        placeholder="Enter your password"
                        required>

                </div>


                <button
                    type="submit"
                    class="btn btn-primary btn-full">

                    Login

                </button>

            </form>


            <p id="message" class="error-message"></p>


            <div class="auth-footer">

                <span>Don't have an account?</span>

                <a href="/registerpage">
                    Register
                </a>

            </div>

        </div>

    </div>


    <script>

        document.getElementById("loginForm")
            .addEventListener(
                "submit",
                async function(event) {

                    event.preventDefault();


                    const email =
                        document.getElementById("email").value;

                    const password =
                        document.getElementById("password").value;


                    const message =
                        document.getElementById("message");


                    message.innerText = "";


                    try {

                        const response =
                            await fetch("/login", {

                                method: "POST",

                                headers: {
                                    "Content-Type":
                                        "application/json"
                                },

                                body: JSON.stringify({

                                    email: email,

                                    password: password

                                })

                            });


                        console.log(
                            "Response status:",
                            response.status
                        );


                        if (!response.ok) {

                            message.innerText =
                                "Wrong login credentials.";

                            return;
                        }


                        const result =
                            await response.json();


                        console.log(
                            "Login successful"
                        );

                        console.log(
                            "Role:",
                            result.role
                        );


                        if (result.role === "ADMIN") {

                            window.location.href =
                                "/admin";

                        }

                        else if (
                            result.role === "COMPANY_ADMIN"
                        ) {

                            window.location.href =
                                "/companyAdmin";

                        }

                        else if (
                            result.role === "EMPLOYEE"
                        ) {

                            window.location.href =
                                "/employee";

                        }

                        else {

                            message.innerText =
                                "Invalid role.";

                        }


                    } catch (error) {

                        console.error(
                            "Login error:",
                            error
                        );

                        message.innerText =
                            "Something went wrong. Please try again.";

                    }

                }
            );

    </script>

</body>

</html>