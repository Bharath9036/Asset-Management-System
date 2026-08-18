<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Employee Registration</title>

    <link rel="stylesheet" href="/css/style.css">

</head>

<body>

    <div class="auth-container">

        <div class="auth-card register-card">

            <h1>Create Account</h1>

            <p class="auth-subtitle">
                Register as an employee
            </p>


            <form id="registerForm">

                <div class="form-group">

                    <label for="fullName">
                        Full Name
                    </label>

                    <input
                        type="text"
                        id="fullName"
                        placeholder="Enter your full name"
                        required>

                </div>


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
                        placeholder="Create a password"
                        required>

                </div>


                <div class="form-group">

                    <label for="phoneNumber">
                        Phone Number
                    </label>

                    <input
                        type="tel"
                        id="phoneNumber"
                        placeholder="Enter phone number"
                        required>

                </div>


                <div class="form-group">

                    <label for="department">
                        Department
                    </label>

                    <input
                        type="text"
                        id="department"
                        placeholder="Enter department"
                        required>

                </div>


                <div class="form-group">

                    <label for="companyName">
                        Company
                    </label>

                    <input
                        type="text"
                        id="companyName"
                        placeholder="Enter company name"
                        required>

                </div>


                <button
                    type="submit"
                    class="btn btn-primary btn-full">

                    Register

                </button>

            </form>


            <p id="message" class="error-message"></p>


            <div class="auth-footer">

                <span>Already have an account?</span>

                <a href="/loginpage">
                    Login
                </a>

            </div>

        </div>

    </div>


    <script>

    document.getElementById("registerForm")
        .addEventListener(
            "submit",
            async function(event) {

                event.preventDefault();

                const message =
                    document.getElementById("message");

                message.innerText = "";

                const registerData = {

                    fullName:
                        document.getElementById("fullName").value,

                    email:
                        document.getElementById("email").value,

                    password:
                        document.getElementById("password").value,

                    phoneNumber:
                        document.getElementById("phoneNumber").value,

                    department:
                        document.getElementById("department").value,

                    companyName:
                        document.getElementById("companyName").value

                };


                try {

                    const response =
                        await fetch(
                            "/register",
                            {
                                method: "POST",

                                headers: {
                                    "Content-Type":
                                        "application/json"
                                },

                                body:
                                    JSON.stringify(registerData)
                            }
                        );


                    // Read response body only ONCE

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
                            "Registration successful. Please login."
                        );

                        window.location.href =
                            "/loginpage";

                    } else {

                        // Print backend exception message

                        message.innerText =
                            result || "Registration failed.";

                    }


                } catch (error) {

                    console.error(
                        "Registration error:",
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