<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Details</title>

<body>

    <div class="container py-5">
        <div class="row">
            <?php foreach ($productdetails as $val) { 

             $quantity = 1;
                foreach ($cart as $item)
                {
                if ($item['product_id'] == $val['product_id'])
                {
                $quantity = $item['quantity'];
                break;
                }
                }  
            ?>
            <div class="col-md-6 text-center">
                <img src="<?php echo base_url()?>uploads/product/<?php echo $val['image']; ?>"
                    class="img-fluid rounded shadow" alt="Product Image">
            </div>


            <div class="col-md-6 details-card" data-id="<?php echo $val['product_id']; ?>"
                data-name="<?php echo $val['product_name']; ?>" data-price="<?php echo $val['price']; ?>"
                data-image="<?php echo base_url()?>uploads/product/<?php echo $val['image']; ?>">
                <h2 class="fw-bold product-title" style="font-size:25px;"><?php echo $val['product_name']; ?></h2>
                <p class=" mb-3">₹ <?php echo $val['price']; ?></p>
                <p>
                    <?php echo $val['description'];?> </p>

                <!-- Quantity Increment/Decrement -->
                <div class="qty-box-minimal mb-3 m-0">
                    <?php if ($this->Homemodel->getCurrentStock($val['product_id']) == 0): ?>
                    <button class="qty-btn-minimal disabled">−</button>
                    <div class="qty-display-minimal"><?php echo $quantity; ?></div>
                    <button class="qty-btn-minimal disabled">+</button>
                    <?php else: ?>
                    <button class="qty-btn-minimal decrement">−</button>
                    <div class="qty-display-minimal"><?php echo $quantity; ?></div>
                    <button class="qty-btn-minimal increment">+</button>
                    <?php endif; ?>
                </div>

                <?php if ($this->Homemodel->getCurrentStock($val['product_id']) == 0): ?>
                <button class="btn btn-primary btn-sm m-0 btn-grocery disabled "><i
                        class="fa-solid fa-cart-shopping"></i>
                    Out of Stock</button>
                <?php else: ?>
                <button class="btn btn-primary btn-sm m-0 btn-grocery  add-to-cart">
                    <i class="fa-solid fa-cart-shopping"></i> Add to Cart
                </button>
                <?php endif; ?>

            </div>
            <?php } ?>
        </div>
    </div>



</body>

</html>