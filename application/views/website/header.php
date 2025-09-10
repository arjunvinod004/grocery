<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Top in Town Foods - Sole Distributor In Ireland</title>
    <input type="hidden" id="base_url" value="<?php echo base_url(); ?>">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link
        href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="<?php echo base_url('assets/website/css/slider.css'); ?>">
    <link rel="stylesheet" href="<?php echo base_url('assets/website/css/grocery.css'); ?>">

</head>

<body>
    <nav class="navbar navbar-expand-lg ">
        <div class="container">
            <a class="navbar-brand" href="#">
                <img src="<?php echo base_url('assets/website/images/Top in Town Logo.png'); ?>" alt=""
                    class="img-fluid">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="<?php echo base_url();?>">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#">About us</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="<?php echo base_url('products'); ?>">Products</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="<?php echo base_url('contact'); ?>">Contact us</a>
                    </li>

                    <li class="nav-item mx-3">
                        <a href="<?php echo base_url('cart'); ?>" class="btn btn-login">Cart <i
                                class="fa-solid fa-cart-shopping"></i>
                            <span class="badge "></span>
                        </a>
                    </li>

                    <li class="nav-item">
                        <a href="<?php echo base_url('logout'); ?>" class="btn btn-login">Logout</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="alert alert-success d-none mt-3 mx-3" role="alert" style="float: right;">

    </div>
</body>

</html>