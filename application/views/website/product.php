<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products</title>
</head>

<body>

    <!-- Product Card 1  start-->
    <section class="featured-product">
        <div class="container">
            <h2 class="section-title">Products</h2>
            <div class="row">
                <?php foreach ($product as $val) { 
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
                <div class=" col-6 col-md-3 ">
                    <div class="offer-card" data-id="<?php echo $val['product_id']; ?>"
                        data-name="<?php echo $val['product_name']; ?>" data-price="<?php echo $val['price']; ?>"
                        data-image="<?php echo base_url()?>uploads/product/<?php echo $val['image']; ?>">
                        <form action="<?php echo base_url('product'); ?>" method="post">
                            <input type="hidden" name="product_id" value="<?php echo $val['product_id']; ?>">
                            <button style="border:none; background:none; padding:0; cursor:pointer;">
                                <img src="<?php echo base_url()?>uploads/product/<?php echo $val['image']; ?>" alt=""
                                    class="img-fluid">
                                <h5 class="product-title"><?php echo $val['product_name']; ?></h5>
                            </button>

                        </form>
                        <p class="product-price">₹<?php echo $val['price']; ?></p>

                        <div class="qty-box-minimal mb-3">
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
                        <button class="btn btn-primary btn-sm btn-grocery disabled "><i
                                class="fa-solid fa-cart-shopping"></i>
                            Out of Stock</button>
                        <?php else: ?>
                        <button class="btn btn-primary btn-sm btn-grocery  add-to-cart">
                            <i class="fa-solid fa-cart-shopping"></i> Add to Cart
                        </button>
                        <?php endif; ?>
                    </div>
                </div>
                <?php } ?>
                <!-- Product Card 1  end-->
            </div>
        </div>
    </section>

</body>

</html>