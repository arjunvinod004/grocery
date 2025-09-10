<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>checkout</title>
</head>

<body>
    <div class="container my-5">
        <div class="row">
            <!-- Left: Customer Details -->
            <div class="col-md-7">
                <div class="card shadow-sm mb-4">
                    <div class="card-header text-white" style="background-color:#1e8a8a;">
                        <h5 class="mb-0">Billing Details</h5>
                    </div>
                    <div class="card-body">
                        <form id="checkoutForm">
                            <?php foreach ($checkoutdetails as $val) { ?>

                            <div class="mb-3">
                                <label for="name" class="form-label">Full Name</label>
                                <input type="text" value="<?php echo $val['name']; ?>" class="form-control"
                                    id="checkoutname" name="checkoutname" placeholder="John Doe" required>
                                <span id="checkout_name_error" class="error errormsg mt-2"></span>
                            </div>
                            <div class="mb-3">
                                <label for="email" class="form-label">Email Address</label>
                                <input type="email" value="<?php echo $val['email']; ?>" class="form-control"
                                    id="checkoutemail" name="checkoutemail" placeholder="example@email.com" required>
                                <span id="checkout_email_error" class="error errormsg mt-2"></span>
                            </div>
                            <div class="mb-3">
                                <label for="phone" class="form-label">Phone Number</label>
                                <input type="text" value="<?php echo $val['phone']; ?>" class="form-control"
                                    id="checkoutphone" name="checkoutphone" placeholder="+91 9876543210" required>
                                <span id="checkout_phone_error" class="error errormsg mt-2"></span>
                            </div>
                            <div class="mb-3">
                                <label for="address" class="form-label">Address</label>
                                <textarea class="form-control" id="checkoutaddress" name="checkoutaddress" rows="3"
                                    placeholder="Enter full address" required><?php echo $val['address']; ?></textarea>
                                <span id="checkout_address_error" class="error errormsg mt-2"></span>
                            </div>
                            <div>
                                <input type="hidden" id="total_amount" value="<?php echo $sumofprice; ?>">
                            </div>
                            <?php } ?>
                        </form>






                    </div>
                </div>
            </div>

            <!-- Right: Order Summary -->
            <div class="col-md-5">
                <div class="card shadow-sm">
                    <div class="card-header  text-white" style="background-color:#1e8a8a;">
                        <h5 class="mb-0">Order Summary</h5>
                    </div>
                    <div class="card-body">
                        <?php foreach ($cart as $val) { ?>
                        <!-- Example Cart Items -->
                        <div class="d-flex justify-content-between mb-2">
                            <span><?php echo $val['name'];?> (x<?php echo $val['quantity'];?>)</span>
                            <span><?php echo $val['product_price'];?></span>
                        </div>
                        <?php } ?>
                        <hr>

                        <div class="d-flex justify-content-between fw-bold">
                            <span>Total</span>
                            <span>₹<?php echo $sumofprice;?></span>
                        </div>


                        <!-- Proceed Button -->
                        <div class="mt-4 d-grid">
                            <button type="submit" form="checkoutForm" class="btn btn-login btn-lg proceed">
                                Place Order
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>


</body>

</html>