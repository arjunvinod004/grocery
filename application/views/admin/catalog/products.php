<div class="application-content dashboard-content">
    <div class="application-content__container container">


        <!--<h1 class="application-content__page-heading">Dishes Catalog</h1>-->

        <div class="search-add-new-dish-list-combo">
            <form class="product-search__form search">
                <input type="text" id="search_product" placeholder="Search for a product" name="search"
                    class="product-search__field search-input1">
                <button type="submit" class="product-search__button"><img
                        src="<?php echo base_url(); ?>assets/admin/images/product-search-icon.svg" width="22"
                        height="23" alt="SearchIcon" class="product-search__icon"></button>
                <ul id="autocomplete-results1" class="autocomplete-results">
                </ul>
            </form>
            <div class="add-new-dish-list-combo">
                <a href="<?php echo base_url('admin/product/addproduct'); ?>" class="add-new-dish-btn btn1">
                    <img src="<?php echo base_url(); ?>assets/admin/images/add-new-dish-icon.svg" alt="add new dish"
                        class="add-new-dish__icon" width="23" height="23">
                    Add New Product
                </a>
            </div>
        </div>
        <div class="product-list" id="search_result_container">

            <?php
            if(!empty($products)){
                // print_r($products);
                $count = 1;
                foreach($products as $val)
        {
                     ?>
            <div class="product-list__item">
                <div class="product-list__item-image-and-details">
                    <?php
                        $path = ($val['image'] != '') ? site_url() . "uploads/product/" . $val['image'] : site_url() . "uploads/product/" . $val['image'];
                    ?>
                    <img src="<?php echo $path; ?>" alt="<?php echo $val['product_name']; ?>"
                        class="product-list__item-img" width="190" height="150">
                    <div class="product-list__item-details">
                        <h3 class="product-list__item-name">
                            <?php echo ($val['product_name'] != '') ? $val['product_name'] : $val['product_name']; ?>
                        </h3>
                        <p class="product-list__item-price">
                            ₹<?php echo $val['price']; ?></p>

                        <div class="product-list__item-stock ">
                            <div class="product-list__item-stock-label p-2">Stock</div>
                            <div class="product-list__item-stock-count ">
                                <?php 
                                     echo $this->Homemodel->getCurrentStock($val['product_id']);
                                ?>
                            </div>
                        </div>


                    </div>
                </div>
                <div class="product-list__item-buttons-block">
                    <div class="product-list__item-buttons-block-one">
                        <a data-bs-toggle="modal" data-bs-target="#Edit-Product"
                            data-id="<?php echo $val['product_id']; ?>" href=""
                            class="product-list__item-buttons-block-btn btn6 edit-btn product-list__item-buttons-block-edit-btn edit_product"><img
                                class="product-list__item-button-img"
                                src="<?php echo base_url(); ?>assets/admin/images/edit-dish-icon.svg" alt="add stock"
                                width="23" height="22">Edit Product</a>

                        <a data-bs-toggle="modal" data-id="<?php echo $val['product_id']; ?>"
                            data-bs-target="#delete-product" href=""
                            class="product-list__item-buttons-block-btn btn6 product-list__item-buttons-block-remove-stock-btn remove_product"><img
                                class="product-list__item-button-img"
                                src="<?php echo base_url(); ?>assets/admin/images/remove-stock-icon.svg"
                                alt="remove stock" width="23" height="22">Remove
                            Product</a>


                        <?php if ($this->Homemodel->getCurrentStock($val['product_id']) == 0): ?>
                        <a data-bs-toggle="modal" data-id="<?php echo $val['product_id']; ?>" href=""
                            class="product-list__item-buttons-block-btn btn6 product-list__item-buttons-block-remove-stock-btn ">
                            <img class="product-list__item-button-img"
                                src="https://img.icons8.com/external-kmg-design-flat-kmg-design/30/external-Out-of-Stock-supply-chain-kmg-design-flat-kmg-design.png"
                                alt="out-of-stock" alt="remove stock" width="30" height="30">
                            Out of Stock
                        </a>
                        <?php endif; ?>




                    </div>
                </div>
            </div>
            <?php $count++; 
        } } ?>

        </div>
        <div class="pagination-wrapper">
            <?= $pagination; ?>
        </div>

    </div>
</div>




<!-- edit product -->
<div class="modal fade" id="Edit-Product" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
    aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title" id="exampleModalLabel">Edit Product</h2>
                <button class="emigo-close-btn" type="button" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="row bg-soft-light mb-3 border1 pt-2">
                    <form class="row mt-0 mb-0" id="edit_products" enctype="multipart/form-data" method="post">
                        <input type="hidden" id="hidden_product_id">
                        <div class="col-md-4">
                            <div class="mb-2">
                                <label class="form-label" for="default-input">category</label>
                                <select class="form-select" name="category_id" id="category_id">
                                    <option value="">Select Category</option>
                                    <?php
                                foreach($categories as $category)
                                {     
                                ?>
                                    <option value="<?=$category['category_id'];?>"
                                        <?php if(isset($productDet[0]['category_id']) && ($productDet[0]['category_id']==$category['category_id'])) echo 'selected';else echo set_select('category_id', $category['category_id'])?>>
                                        <?=$category['category_name'];?>
                                    </option>
                                    <?php
                                }
                                ?>
                                </select>

                                <span class="error errormsg mt-2" id="category_edit_error"></span>
                                <div id="general_error" class="error errormsg"></div>
                            </div>
                        </div>



                        <div class="col-md-4">
                            <div class="mb-2">
                                <label class="form-label" for="default-input">subcategory</label>
                                <select class="form-select subcategoryy_id" name="subcategory_id" id="subcategory_id">
                                    <option value="">select Subcategories</option>
                                    <?php
                                foreach($subcategories as $category)
                                {
                                    
                                ?>
                                    <option value="<?=$category['id'];?>"
                                        <?php if(isset($productDet[0]['id']) && ($productDet[0]['id']==$category['id'])) echo 'selected';else echo set_select('id', $category['id'])?>>
                                        <?=$category['name'];?></option>
                                    <?php
                                }
                                ?>
                                </select>

                                <span class="error errormsg mt-2" id="subcategory_id_edit_error"></span>
                                <div id="general_error" class="error errormsg"></div>
                            </div>
                        </div>


                        <div class="col-md-4">
                            <div class="mb-2">
                                <label class="form-label" for="default-input">Product Name</label>
                                <input class="form-control" value="" type="text" placeholder="Product Name"
                                    name="product_name" id="product_name">
                                <span class="error errormsg mt-2" id="product_edit_name_error"></span>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="mb-2">
                                <label class="form-label" for="default-input"> Price </label>
                                <input class="form-control" value="" type="text" placeholder="Price" name="price"
                                    id="price">
                                <span class="error errormsg mt-2" id="price_edit_error"></span>
                            </div>
                        </div>

                        <div class="col-md-12">
                            <div class="mb-2">
                                <label class="form-label" for="default-input"> Description </label>
                                <textarea style="height: 15px;" class="form-control summernote" value="" type="text"
                                    placeholder="English" name="product_description"
                                    id="product_description"></textarea>
                                <span class="error errormsg mt-2" id="product_description_edit_error"></span>
                            </div>
                        </div>



                        <div class="col-md-5">
                            <div class="mb-2">
                                <label class="form-label" for="default-input"> Current Stock Quantity</label>
                                <input class="form-control" value="" type="text" readonly placeholder=""
                                    name="product_stock" id="product_stock">
                                <span class="error errormsg mt-2" id="product_stock_error"></span>
                            </div>
                        </div>



                        <div class="col-md-5">
                            <div class="mb-2">
                                <label class="form-label" for="default-input">Enter Stock Quanity</label>
                                <input class="form-control" value="" type="text" placeholder="Enter Stock Quanity"
                                    name="update_product_stock" id="update_product_stock">
                                <span class="error errormsg mt-2" id="update_product_stock_edit_error"></span>
                            </div>
                        </div>


                        <div class="col-md-4">
                            <div class="image-item">
                                <p class="product-list__item-name fw-bold">Thumbnail Image</p>
                                <img id="previewImage" src="" width="100" class="" />
                                <input type="hidden" name="image_id" id="image_id" value="">
                                <input type="file" name="image" class="form-control" />
                                <span id="product_image_error" class="error errormsg mt-2"></span>
                            </div>
                        </div>

                        <div class="col-md-4  d-none">
                            <div class="image-item">
                                <p class="product-list__item-name fw-bold">Product Image 1</p>
                                <img id="previewImage1" src="" width="100" class="" />
                                <input type="hidden" name="image_id1" id="image_id1" value="">
                                <input type="file" name="image1" class="form-control" />
                                <span id="product_image1_error" class="error errormsg mt-2"></span>
                            </div>
                        </div>

                        <div class="col-md-4  d-none">
                            <div class="image-item">
                                <p class="product-list__item-name fw-bold">Product Image 2</p>
                                <img id="previewImage2" src="" width="100" class="" />
                                <input type="hidden" name="image_id2" id="image_id2" value="">
                                <input type="file" name="image2" class="form-control" />
                                <span id="product_image2_error" class="error errormsg mt-2"></span>
                            </div>
                        </div>

                        <div class="col-md-4  d-none">
                            <div class="image-item">
                                <p class="product-list__item-name fw-bold">Product Image 3</p>
                                <img id="previewImage3" src="" width="100" class="" />
                                <input type="hidden" name="image_id3" id="image_id3" value="">
                                <input type="file" name="image3" class="form-control" />
                                <span id="product_image3_error" class="error errormsg mt-2"></span>
                            </div>
                        </div>



                        <div class="col-md-12 mt-2">
                            <div class="justify-content-center" style="float: right;">
                                <button class="btn btn-primary w-md" type="button" id="save_product">Update</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

        </div>
    </div>
</div>



</div>

<!-- edit product -->