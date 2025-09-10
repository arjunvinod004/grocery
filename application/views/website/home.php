<!DOCTYPE html>
<html lang="en">


<body>
    <!-- Categories -->
    <section class="featured-product" id="products">
        <div class="container">
            <h2 class="section-title">Categories</h2>
            <div class="row">
                <?php foreach ($categories as $category) { ?>
                <div class=" col-6 col-md-3 ">
                    <div class="offer-card">
                        <form action="<?php echo base_url('category/'); ?>" method="post">
                            <input type="hidden" name="category_id" value="<?php echo $category['category_id']; ?>">
                            <button type="submit" style="border:none; background:none; padding:0; cursor:pointer;">
                                <img src="<?php echo base_url();?>uploads/categories/<?php echo $category['category_img']; ?>"
                                    alt="" class="img-fluid">
                                <h5 class="product-title"><?php echo $category['category_name']; ?></h5>
                            </button>
                        </form>
                    </div>
                </div>
                <?php } ?>
            </div>
        </div>
    </section>


    <!-- banner section -->

    <section class="grocery-banner">
        <div class="container">
            <div class="row">
                <div class="col-md-6 col-12">
                    <div class="text-center">
                        <img src="<?php echo base_url('uploads/banner/' . $bannerimages['offer_image_1']); ?>"
                            alt="Grocery Store Promotion" class="img-fluid w-100"
                            style="height: 30vh; object-fit: cover;">
                    </div>
                </div>
                <div class="col-md-6 col-12">
                    <div class="text-center">
                        <img src="<?php echo base_url('uploads/banner/' . $bannerimages['offer_image_2']); ?>"
                            alt="Grocery Store Promotion" class="img-fluid w-100"
                            style="height: 30vh; object-fit: cover;">
                    </div>
                </div>
    </section>
</body>

</html>