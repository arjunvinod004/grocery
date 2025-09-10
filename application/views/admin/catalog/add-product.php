<div class="application-content add-new-dish">
    <div class="application-content__container container add-new-dish__container">
        <a href="<?php echo base_url('admin/product'); ?>" class="add-new-dish-btn btn1 mb-3">
            <img src="https://img.icons8.com/ios-filled/30/FFFFFF/circled-left-2.png
                        " alt="add new dish" class="add-new-dish__icon" width="23" height="23">
            Back
        </a>
        <h1 class="application-content__page-heading">Add New Product</h1>
        <div class="add-new-dish-form">

            <form id="add-new-product" method="post" enctype="multipart/form-data" class="add-new-dish-form__body">

                <div class="add-new-dish-form__section-container">
                    <div class="add-new-dish-form__section ">
                        <h2 class="add-new-dish-form__section-heading">Product Details</h2>
                        <div class="form__field-container-group gc">

                            <div class="form__field-container xs12 lg4 d-none ">
                                <label class="form__label">Select Product</label>
                                <select class="form__input-select select_product " name="select_product">
                                    <option value="0">Default Product</option>
                                    <option value="1">Export Product</option>
                                </select>
                                <div class="form__validation">
                                    <span id="select_product_error" class="error errormsg mt-2"></span>
                                </div>
                            </div>

                            <div class="form__field-container xs12 lg4">
                                <label class="form__label">Category</label>
                                <select class="form__input-select" name="category_id" id="category">
                                    <option value="">Select Category</option>
                                    <?php
                          foreach($categories as $category)
                          {
                          ?>
                                    <option value="<?=$category['category_id'];?>"
                                        <?php echo set_select('category_id', $category['category_id'])?>>
                                        <?=$category['category_name'];?></option>
                                    <?php
                          }
                          ?>
                                </select>
                                <div class="form__validation">
                                    <span id="category_id_error" class="error errormsg mt-2"></span>
                                </div>
                            </div>


                            <div class="form__field-container xs12 lg4 textbox d-none">
                                <label class="form__label">SubCategory</label>
                                <select class="form__input-select subcategory_id " name="subcategory_id">
                                </select>
                                <div class="form__validation">
                                    <span id="subcategory_id_error" class="error errormsg mt-2"></span>
                                </div>
                            </div>

                            <div class="form__field-container xs12 lg4">
                                <label class="form__label">Product Name</label>
                                <input type="text" class="form__input-text" value="" name="product_name"
                                    style="width:100%;">


                                <span id="product_name_error" class="error errormsg mt-2"></span>
                            </div>


                            <div class="form__field-container xs12 lg4">
                                <label class="form__label">Price</label>
                                <input type="text" class="form__input-text" value="" name="product_price"
                                    style="width:100%;">
                                <span id="product_price_error" class="error errormsg mt-2"></span>
                            </div>

                            <div class="form__field-container xs12 lg12">
                                <label class="form__label fw-bold">Description</label>
                                <textarea type="text" class="form__input-text summernote" value=""
                                    name="product_description" style="width:100%;"></textarea>
                                <span id="product_description_error" class="error errormsg mt-2"></span>
                            </div>

                        </div>


                    </div>
                    <div class="add-new-dish-form__section">
                        <h2 class="add-new-dish-form__section-heading">Product Images</h2>

                        <div id="image-container" class="product-images">
                            <div class="image-item">
                                <p class="product-list__item-name fw-bold">Thumbnail Image</p>
                                <img id="previewImage1" src="" width="100" class="d-none" />
                                <input type="file" name="image1" class="form-control" />
                                <span id="product_image_error" class="error errormsg mt-2"></span>
                            </div>
                        </div>
                    </div>
                </div>
                <button class="btn btn1 mt-2" type="button" id="add_product">SAVE PRODUCT</button>

        </div>
        </form>
    </div>
</div>
</div>
</div>
</div>
</div>
</div>
</form>
</div>
</body>

</html>