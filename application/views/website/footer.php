 <!-- Footer -->
 <footer class="footer" id="contact">
     <div class="container">
         <div class="row">
             <div class="col-lg-3 col-md-6 mb-4">
                 <div class="footer-brand">
                     <img src="<?php echo base_url('assets/website/images/Top in Town Logo.png'); ?>" alt="">
                     <p class="mt-3">Top in Town Trading is now one of the Ireland's leading independent wholesalers
                         and distributors of frozen food products to the wholesalers, supermarkets.</p>
                 </div>
             </div>
             <div class="col-lg-2 col-md-6 mb-4">
                 <h5>Links</h5>
                 <ul>
                     <li><a href="#home">Home</a></li>
                     <li><a href="#about">About us</a></li>
                     <li><a href="#products">Products</a></li>
                     <li><a href="#blog">Blog</a></li>
                     <li><a href="#contact">Contact us</a></li>
                 </ul>
             </div>
             <div class="col-lg-4 col-md-6 mb-4">
                 <h5>Contact</h5>
                 <p>Unit 6 Fonthill Business Park<br>
                     The Courtyard, Fonthill Rd,<br>
                     Dublin 22, D22 F2PO, Ireland<br>
                     Ph: +353 87 960 0523</p>
             </div>
             <div class="col-lg-3 col-md-6 mb-4">
                 <h5>Follow us</h5>
                 <div class="social-icons">
                     <a href="#"><i class="fab fa-facebook-f"></i></a>
                     <a href="#"><i class="fab fa-twitter"></i></a>
                     <a href="#"><i class="fab fa-instagram"></i></a>
                     <a href="#"><i class="fab fa-linkedin-in"></i></a>
                 </div>
             </div>
         </div>
         <hr style="border-color: #2c9999; margin: 2rem 0 1rem;">
         <div class="text-center">
             <p>
                 &copy; 2025, All Rights Reserved </p>

             <!-- Powered By <a target="_blank" href="https://www.coinoneglobal.com/" style="color: #f8f9fb; text-decoration: none;">Coinone</a> -->


         </div>
     </div>
 </footer>


 <!-- Success Modal -->
 <div class="modal fade" id="successModal" tabindex="-1">
     <div class="modal-dialog modal-sm modal-dialog-centered">
         <div class="modal-content text-center">
             <div class="modal-body text-success fw-bold"></div>
         </div>
     </div>
 </div>
 <!-- success modal -->


 <!-- out of stock Modal -->
 <div class="modal fade" id="stockModal" tabindex="-1">
     <div class="modal-dialog modal-sm modal-dialog-centered">
         <div class="modal-content text-center">
             <div class="modal-body text-success fw-bold"></div>
         </div>
     </div>
 </div>
 <!-- out of stock Modal -->

 <!-- Delete Modal -->
 <div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
     <div class="modal-dialog modal-sm modal-dialog-centered">
         <div class="modal-content text-center">
             <div class="modal-body">
                 <input type="hidden" id="delete_id">
                 <p id="delete_message">Are you sure you want to delete this item?</p>
             </div>
             <div class="modal-footer justify-content-center">
                 <button class="btn btn-light" type="button" data-bs-dismiss="modal">No</button>
                 <button class="btn btn-danger" id="confirmDeleteBtn" type="button">Yes</button>
             </div>
         </div>
     </div>
 </div>

 <!-- Delete Modal end -->

 <!-- Bootstrap JS -->
 <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
 <script src="https://code.jquery.com/jquery-3.7.1.min.js"
     integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
 <script src="<?php echo base_url(); ?>assets/js/common.js"></script>
 <script type="module" src="<?php echo base_url();?>assets/admin/js/adminscript.js"></script>