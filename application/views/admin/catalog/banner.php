<!-- Start right Content here -->
<!-- ============================================================== -->
<div class="">
    <div class="page-content p-2">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <div class="add-new-dish-list-combo mb-3">
                        <a href="<?php echo base_url('admin/settings'); ?>" class="add-new-dish-btn btn1">
                            <img src="https://img.icons8.com/ios-filled/30/FFFFFF/circled-left-2.png
                        " alt="add new dish" class="add-new-dish__icon" width="23" height="23">
                            Back
                        </a>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="">
                    <div class="table-responsive-sm">
                        <table id="example" class="table table-striped" style="width:100%">
                            <thead style="background: #e5e5e5;">
                                <tr>
                                    <th>No</th>
                                    <th>Banner Image</th>
                                    <th>Offer Image 1</th>
                                    <th>Offer Image 2</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>

                                <?php
                       if(!empty($banners)){
                       $count = 1;
                       foreach($banners as $val){ ?>
                                <tr>
                                    <td><?php echo $count;?></td>

                                    <td>
                                        <img src="<?php echo base_url('uploads/banner/'.$val['slider_banner_image']); ?>"
                                            alt="" width="60px" height="100px">
                                    </td>

                                    <td>
                                        <img src="<?php echo base_url('uploads/banner/'.$val['offer_image_1']); ?>"
                                            alt="" width="60px" height="100px">
                                    </td>


                                    <td>
                                        <img src="<?php echo base_url('uploads/banner/'.$val['offer_image_2']); ?>"
                                            alt="" width="60px" height="100px">
                                    </td>

                                    <td class="pb-0 pt-0 d-flex">
                                        <input type="hidden" name="id" value="<?php echo $val['id']; ?>">
                                        <button class="btn tblEditBtn edit_banner pl-0 pr-0" type="submit"
                                            data-bs-toggle="modal" data-id="<?php echo $val['id']; ?>"
                                            data-bs-original-title="Edit Banner" data-bs-target="#edit-banner"><i
                                                class="fa fa-edit"></i></button>

                                    </td>
                                </tr>
                                <?php $count++; }} ?>

                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>



        <!-- edit banner -->
        <div class="modal fade" id="edit-banner" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
            aria-hidden="true">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h2 class="modal-title" id="exampleModalLabel">Edit Banner Image</h2>
                        <button class="emigo-close-btn" type="button" data-bs-dismiss="modal"
                            aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row bg-soft-light mb-3 border1 pt-2">
                            <form class="row mt-0 mb-0" id="edit_banner" enctype="multipart/form-data" method="post">
                                <input type="hidden" id="hidden_banner_id" value="">


                                <div class="col-md-4">
                                    <div class="mb-2">
                                        <label class="form-label" for="default-input">Banner Image</label>
                                        <input type="hidden" class="form-control" name="existing_banner_image" value=""
                                            id="existing_banner_image">
                                        <input type="file" class="form-control banner_image" name="banner_image"
                                            value="" data-type="slider_banner_image">
                                        <img id="preview_banner_image" alt="" style="max-width: 150px;">
                                        <span class="error errormsg mt-2" id="banner_image_error"></span>
                                    </div>
                                </div>



                                <div class="col-md-4">
                                    <div class="mb-2">
                                        <label class="form-label" for="default-input">Offer Image 1</label>
                                        <input type="hidden" class="form-control" name="existing_offer_image_1"
                                            id="existing_offer_image_1" value="">
                                        <input type="file" class="form-control banner_image" name="offer_image_1"
                                            value="" data-type="offer_image_1">
                                        <img id="preview_offer_image_1" src="" alt="" style="max-width: 150px;">
                                        <span class="error errormsg mt-2" id="offer_image_1_error"></span>
                                    </div>
                                </div>



                                <div class="col-md-4">
                                    <div class="mb-2">
                                        <label class="form-label" for="default-input">Offer Image 2</label>
                                        <input type="hidden" class="form-control" name="existing_offer_image_2">
                                        <input type="file" class="form-control banner_image" name="offer_image_2"
                                            value="" data-type="offer_image_2" id="existing_offer_image_2">
                                        <img id="preview_offer_image_2" src="" alt="" style="max-width: 150px;">
                                        <span class="error errormsg mt-2" id="offer_image_2_error"></span>
                                    </div>
                                </div>



                                <div class="col-md-12">
                                    <div class="justify-content-center" style="float: right;">
                                        <button class="btn btn-primary w-md" type="button"
                                            id="save_banner">Update</button>
                                    </div>
                                </div>

                            </form>

                        </div>
                    </div>

                </div>
            </div>
        </div>

    </div>

    <!-- edit slider -->














</div>