<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart</title>
</head>

<body>

    <div class="container py-5">
        <h2 class="mb-4">Your Shopping Cart</h2>

        <!-- Cart Table -->
        <table class="table table-bordered align-middle">
            <thead class="">
                <tr>
                    <th>Image</th>
                    <th>Product</th>
                    <th width="120">Price</th>
                    <th width="180">Quantity</th>
                    <th width="120">Totalprice</th>
                    <th width="50">Actions</th>
                </tr>
            </thead>
            <tbody id="cart-items">
                <?php foreach ($cart as $val) { ?>
                <!-- Example Row -->
                <tr class="cart-item" data-id="<?php echo $val['product_id']; ?>"
                    data-name="<?php echo $val['name']; ?>" data-price="<?php echo $val['price']; ?>"
                    data-image="<?php echo base_url()?>uploads/product/<?php echo $val['image']; ?>">
                    <td>
                        <img src=" <?php echo $val['image']; ?>" class="img-fluid" width="60px" height="50px"
                            alt="Product Image">
                    </td>


                    <td><?php echo $val['name']; ?></td>

                    <td>₹ <span class="price"><?php echo $val['price']; ?></span></td>

                    <td>
                        <div class="qty-box-minimal ">
                            <button class="qty-btn-minimal cart-decrement">−</button>
                            <div class="qty-display-minimal"><?php echo $val['quantity']; ?></div>
                            <button class="qty-btn-minimal cart-increment">+</button>
                        </div>
                    </td>

                    <td>₹ <span class="item-total">
                            <?php echo $val['product_price']; ?>
                        </span>
                    <td>
                        <button class="btn btn-sm btn-danger delete-cart" data-id="<?php echo $val['product_id']; ?>"><i
                                class="fa fa-trash"></i></button>
                    </td>
                </tr>
                <?php } ?>
                <?php if (empty($cart)) { ?>
                <tr>
                    <td colspan="6" class="text-center fw-bold">Your cart is empty.</td>
                </tr>
                <?php } ?>


            </tbody>
        </table>

        <!-- Cart Summary -->
        <div class="d-flex justify-content-between align-items-center mt-4">
            <button class="btn btn-login fw-bold">Total : ₹<?php echo $sumofprice ?></button>
            <!-- <h4>Total: ₹ <span id=" cart-total"><?php echo $sumofprice ?></span>
                </h4> -->
            <div>
                <a href="
                <?php echo base_url('');?>" class="btn btn-login">Continue Shopping</a>

                <?php if (!empty($cart)) { ?>
                <a href="<?php echo base_url('checkout'); ?>" class="btn btn-login">Checkout</a>
                <?php } ?>
            </div>
        </div>

    </div>


</body>

</html>