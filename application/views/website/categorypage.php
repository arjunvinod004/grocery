<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Page</title>
    <link rel="stylesheet" href="<?php echo base_url('assets/website/css/productfound.css'); ?>">
</head>

<body>

    <!-- logo display -->
    <section class="featured-brands" id="products">
        <div class="container">
            <h2 class="section-title">SubCategory</h2>
            <div class="row">
                <?php foreach ($subcategory as $val) { ?>
                <div class=" col-6 col-md-2">
                    <div class="offer-card">
                        <form class="row g-3" action="<?php echo base_url('subcategory'); ?>" method="post">
                            <input type="hidden" name="subcategory_id" value="<?php echo $val['id']; ?>">
                            <input type="hidden" name="category_id" value="<?php echo $val['category_id']; ?>">
                            <button type="submit" style="border:none; background:none; padding:0; cursor:pointer;">
                                <img src="<?php echo base_url();?>uploads/subcategories/<?php echo $val['image']; ?>"
                                    alt="" class="img-fluid subcategory-image">
                                <h5 class="product-title"><?php echo $val['name']; ?></h5>
                            </button>
                        </form>

                    </div>
                </div>
                <?php } ?>
            </div>
            <?php if (empty($subcategory)) { ?>
            <div class="row mt-n4">
                <div class="icon-container">
                    <div class="paint-icon mt-5">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <circle cx="11" cy="11" r="8"></circle>
                            <path d="m21 21-4.35-4.35"></path>
                        </svg>
                    </div>
                </div>
                <h2 class="title text-center">No Subcategories Found</h2>
            </div>
            <?php } ?>
        </div>
    </section>

    <!-- logo display ends -->

    <section class="featured-product">
        <div class="container">
            <h2 class="section-title">Products</h2>
            <div class="row">
                <?php foreach ($products as $val) { 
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
                            <p class="product-price">₹<?php echo $val['price']; ?></p>
                        </form>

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
                        <button class="btn btn-primary btn-sm btn-grocery disabled out-of-stock"><i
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

            <?php if (empty($products)) { ?>
            <div class="row mt-n4">
                <div class="icon-container">
                    <div class="paint-icon mt-5">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <circle cx="11" cy="11" r="8"></circle>
                            <path d="m21 21-4.35-4.35"></path>
                        </svg>
                    </div>
                </div>
                <h2 class="title text-center">No Products Found</h2>
            </div>
            <?php } ?>
        </div>
    </section>

</body>

</html>