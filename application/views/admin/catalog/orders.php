<!-- Start right Content here -->
<!-- ============================================================== -->

<style>
.order-modal {
    background: rgba(255, 255, 255, 0.98);
    backdrop-filter: blur(20px);
    border-radius: 25px;
    box-shadow: 0 30px 60px rgba(0, 0, 0, 0.15);
    max-width: 1200px;
    margin: 0 auto;
    border: 1px solid rgba(255, 255, 255, 0.3);
    overflow: hidden;
    animation: slideInUp 0.5s ease;
}

.modal-header {
    background: linear-gradient(135deg, #f8f9ff 0%, #e8ecff 100%);
    color: white;
    padding: 2rem 2.5rem;
    border: none;
    position: relative;
    overflow: hidden;
}

.modal-header::before {
    content: '';
    position: absolute;
    top: 0;
    right: 0;
    width: 200px;
    height: 200px;
    background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 50%);
    transform: translate(50px, -50px);
}

.modal-title {
    font-size: 1.8rem;
    font-weight: 300;
    margin: 0;
    display: flex;
    align-items: center;
    gap: 1rem;
}

.vieworder {
    background: rgb(167 153 153 / 20%);
    /* background: rgba(255, 255, 255, 0.2); */
    padding: 0.5rem 1rem;
    border-radius: 20px;
    font-size: 0.9rem;
    font-weight: 500 !important;
    color: #464c4e;
}

.close-btn {
    background: rgba(255, 255, 255, 0.2);
    border: none;
    color: white;
    width: 45px;
    height: 45px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1.2rem;
    transition: all 0.3s ease;
    position: relative;
    z-index: 10;
}

.close-btn:hover {
    background: rgba(255, 255, 255, 0.3);
    transform: rotate(90deg);
    color: white;
}

.modal-body {
    padding: 2.5rem;
}

.product-table {
    background: white;
    border-radius: 20px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
    overflow: hidden;
    margin-bottom: 2rem;
    border: none;
}

.product-table thead {
    background: linear-gradient(135deg, #f8f9ff 0%, #e8ecff 100%);
}

.product-table th {
    border: none;
    padding: 1.5rem 1.25rem;
    font-weight: 600;
    color: #2d3436;
    text-transform: uppercase;
    font-size: 0.85rem;
    letter-spacing: 0.5px;
}

.product-table td {
    border: none;
    padding: 0.5rem 0.25rem;
    vertical-align: middle;
    border-bottom: 1px solid #f1f2f6;
}

.product-table tbody tr:hover {
    background: rgba(108, 92, 231, 0.03);
    transition: all 0.3s ease;
}

.product-image {
    width: 70px;
    height: 70px;
    border-radius: 15px;
    object-fit: cover;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s ease;
}

.product-image:hover {
    transform: scale(1.1);
}

.product-name {
    font-weight: 600;
    color: #2d3436;
    margin: 0;
}

.quantity-badge {
    background: linear-gradient(135deg, #fd79a8, #fdcb6e);
    color: white;
    padding: 0.5rem 1rem;
    border-radius: 20px;
    font-weight: 600;
    font-size: 0.9rem;
    display: inline-flex;
    align-items: center;
    gap: 0.3rem;
}

.price-text {
    font-weight: 700;
    color: #6c5ce7;
    font-size: 1.1rem;
}

.amount-text {
    font-weight: 700;
    color: #00b894;
    font-size: 1.1rem;
}

.summary-section {
    background: linear-gradient(135deg, #f8f9ff 0%, #e8ecff 100%);
    border-radius: 20px;
    padding: 2rem;
    margin-bottom: 2rem;
}

.summary-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 1rem 0;
    border-bottom: 1px solid rgba(108, 92, 231, 0.1);
}

.summary-row:last-child {
    /* border-bottom: 2px solid #6c5ce7; */
    font-weight: 700;
    font-size: 1.2rem;
    color: #6c5ce7;
}

.summary-label {
    color: #636e72;
    font-weight: 500;
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

.summary-value {
    font-weight: 600;
    color: #2d3436;
}



@keyframes slideInUp {
    from {
        opacity: 0;
        transform: translateY(50px);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@media (max-width: 768px) {
    .modal-body {
        padding: 1.5rem;
    }

    .action-buttons {
        flex-direction: column;
    }


}
</style>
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


            <!-- Tab -->
            <div class="tab-content" id="pills-tabContent">
                <!-- Retail -->
                <div class="tab-pane fade show active order-tab" id="pills-retail" role="tabpanel"
                    aria-labelledby="pills-retail-tab">

                    <div class="row">
                        <div class="">
                            <div class="table-responsive-sm">
                                <table id="example" class="table table-striped" style="width:100%">
                                    <thead style="background: #e5e5e5;">
                                        <tr>
                                            <th>No</th>
                                            <th>Order No</th>
                                            <th>Customer Name</th>
                                            <th>Date</th>
                                            <th>Phone No</th>
                                            <th>Total Amount</th>
                                            <th>Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>

                                        <?php
                       if(!empty($orders)){
                       $count = 1;
                       foreach($orders as $val){ ?>
                                        <!-- <?php echo $orders;?> -->
                                        <?php if($val['order_type'] == 'rt'){ ?>
                                        <tr>
                                            <td><?php echo $count;?></td>
                                            <td><?php echo $val['order_no'];?></td>
                                            <td>
                                                <?php echo $val['name'];?>
                                            </td>

                                            <td><?php echo $val['date'];?></td>
                                            <td><?php echo $val['phone'];?></td>
                                            <td><?php echo $val['total_amount'];?></td>

                                            <td class="pb-0 pt-0 d-flex">

                                                <button
                                                    class="btn btn-success btn-sm  p-1 m-2  btn-sm tblEditBtn edit_order "
                                                    type="submit" data-bs-toggle="modal"
                                                    data-id="<?php echo $val['order_no']; ?>"
                                                    data-bs-target="#edit-order">View Details</button>
                                                <!-- <a class="btn tblDelBtn pl-0 pr-0 del_category" type="button"
                                            data-bs-toggle="modal" data-id="<?php echo $val['id']; ?>"
                                            data-bs-original-title="Delete Category" data-bs-target="#delete-category"><i
                                                class="fa fa-trash"></i></a> -->

                                            </td>
                                        </tr>
                                        <?php $count++; }} ?>
                                        <?php } ?>

                                    </tbody>
                                </table>


                            </div>
                        </div>
                    </div>
                </div>
                <!-- Retail End -->




            </div>


        </div>



        <!-- Modal for detailed view -->
        <div class="modal fade" id="emp_informations" tabindex="-1" aria-labelledby="exampleModalLabel"
            aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5" id="exampleModalLabel">Employee Details</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <iframe src="emp-informations.html" style="width: 100%; height: 500px;"></iframe>
                    </div>
                </div>
            </div>
        </div>


        <!-- end -->
    </div>

    <!-- edit order -->
    <div class="modal fade" id="edit-order" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
        aria-hidden="true">
        <div class="modal-dialog modal-xl" role="document">
            <div class="modal-content">
                <div class="modal-title modal-header">




                    <h2 class="modal-title vieworder" id="exampleModalLabel">view Order </h2>
                    <!-- <span class="vieworder"></span> -->
                    <button class="emigo-close-btn" type="button" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form class="row mt-0 mb-0" id="edit_order" enctype="multipart/form-data" method="post">
                        <input type="hidden" id="hidden_order_id" value="">
                        <div class="row">
                            <div class="table-responsive-sm">
                                <table id="orders" class="table table-striped product-table" style="width:100%">
                                    <thead style="background: #e5e5e5;">
                                        <tr>

                                            <!-- <th>Order No</th> -->
                                            <th>Image</th>
                                            <th>Product Name</th>
                                            <th>Quantity</th>
                                            <th>Price</th>
                                            <th> Total Amount</th>

                                        </tr>
                                    </thead>
                                    <tbody>

                                        <tr>
                                            <td id="order_no"></td>
                                            <td id="product_name"></td>
                                            <td id="quantity"></td>
                                            <td id="Total_Amount"></td>

                                            <!-- <td class="pb-0 pt-0 d-flex"> -->

                                            <!-- <button class="btn btn-success btn-sm  p-1 m-2  btn-sm tblEditBtn edit_order " type="submit" data-bs-toggle="modal" data-id="3" data-bs-target="#edit-order">View Details</button> -->
                                            <!-- <a class="btn tblDelBtn pl-0 pr-0 del_category" type="button"
                                            data-bs-toggle="modal" data-id="3"
                                            data-bs-original-title="Delete Category" data-bs-target="#delete-category"><i
                                                class="fa fa-trash"></i></a> -->

                                            <!-- </td> -->
                                        </tr>

                                    </tbody>
                                </table>


                                <div class="summary-section">
                                    <h5 class="mb-3">
                                        <i class="fas fa-file-invoice-dollar me-2"></i>
                                        <strong style="font-size:16px !important;">Order Summary</strong>
                                    </h5>


                                    <!-- <div class="summary-row shippingcharges">
                                        <span class="summary-label">
                                            <i class="fas fa-shipping-fast"></i>
                                            Shipping Charges
                                        </span>
                                        <span class="summary-value" id="shipping_charges"></span>
                                    </div>

                                    <div class="summary-row couponcode">
                                        <span class="summary-label">
                                            <i class="fas fa-percent"></i>
                                            Coupon Discount
                                        </span>
                                        <span class="summary-value text-success " id="coupon_code">-</span>
                                    </div> -->

                                    <div class="summary-row">
                                        <span class="summary-label">
                                            <i class="fas fa-receipt"></i>
                                            <strong>Total Amount</strong>
                                        </span>
                                        <span class="summary-value" id="total_price"></span>
                                    </div>
                                </div>





                            </div>

                        </div>
                    </form>
                </div>

            </div>
        </div>
    </div>

</div>

<!-- edit country -->



<!-- success modal -->
<div class="modal fade" id="successModal" tabindex="-1" aria-labelledby="confirmModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h1 class="emigo-modal__heading" id="exampleModalLabel"></h1>
                <button type="button" class="emigo-close-btn" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">

            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary reload-close-btn" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>
<!-- success modal -->


<!-- delete user -->
<div class="modal fade " id="delete-category" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-sm">
        <div class="modal-content">
            <div class="modal-header">
                <h1 class="modal-title fs-5" id="exampleModalLabel">Delete</h1>
                <button type="button" class="emigo-close-btn" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <!-- if response within jquery -->
                <div class="message d-none" role="alert"></div>
                <input type="hidden" name="id" id="delete_cat_id" value="" />
                <?php echo are_you_sure; ?>
            </div>
            <div class="modal-footer"><button class="btn btn-primary" type="button" data-bs-dismiss="modal">No</button>
                <button class="btn btn-secondary" id="yes_cat_user" type="button" data-bs-dismiss="modal">Yes</button>
            </div>

            </form>
        </div>
    </div>
</div>
<!-- delete user -->










</div>