<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
</head>

<body>
    <div class="row">
        <!-- Left: Customer Details -->
        <div class="col-md-4 mx-auto mt-5 mb-5">
            <div class="card shadow-lg border-0 rounded-3">
                <div class="card-header text-white text-center rounded-top-3" style="background-color: #1e8a8a;">
                    <h5 class="mb-0">Welcome Back</h5>
                    <small>Please login to continue</small>
                </div>
                <div class="card-body p-4">
                    <form id="loginForm" action="<?php echo base_url('website/login'); ?>" method="post">

                        <!-- Email -->
                        <div class="form-floating mb-3">
                            <input type="email" class="form-control rounded-3" id="loginusername" name="email"
                                placeholder="name@example.com" required>
                            <span id="login_username_error" class="error errormsg mt-2"></span>
                            <label for="loginEmail">Username</label>
                        </div>

                        <!-- Password -->
                        <div class="form-floating mb-3">
                            <input type="password" class="form-control rounded-3" id="loginpassword" name="password"
                                placeholder="Enter password" required>
                            <span id="login_password_error" class="error errormsg mt-2"></span>
                            <label for="loginPassword">Password</label>
                        </div>

                        <!-- Login Button -->
                        <div class="d-grid mb-3">
                            <button type="submit" class="btn btn-login btn-lg rounded-3 login-btn">
                                <i class="fa-solid fa-right-to-bracket me-2"></i> Login
                            </button>
                        </div>


                    </form>

                </div>


            </div>

            <div class="checkout">
                <div class="alert alert-danger mt-3 d-none" role="alert">

                </div>

                <div class="alert alert-success  mt-3 d-none" role="alert">
                    go to <a style="text-decoration: none;"
                        href="<?php echo base_url('website/checkout');?>">checkout</a>
                </div>
            </div>


        </div>

</body>

</html>