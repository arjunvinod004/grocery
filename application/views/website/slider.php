   <!-- Hero Section Slider -->
   <section id="heroCarousel" class="carousel slide hero-section" data-bs-ride="carousel" data-bs-interval="5000">

       <div class="carousel-inner">
           <!-- Slide 1 -->
           <section class="hero-banner d-flex align-items-center">
               <div class="container">
                   <div class="row align-items-center">
                       <div class="col-lg-6">
                           <div class="hero-content">
                               <!-- Logo Slider -->
                               <div class="logo-slider-section">
                                   <div class="logo-carousel">
                                       <div class="logo-track">
                                           <!-- First set -->
                                           <?php foreach ($slider as $val) { ?>
                                           <div class="brand-logo">
                                               <img src="<?php echo base_url();?>uploads/slider/<?php echo $val['image']; ?>"
                                                   alt="" class="logo-content">
                                           </div>
                                           <?php } ?>
                                       </div>
                                   </div>
                               </div>
                               <!-- End Logo Slider -->
                               <h1 class="hero-title">
                                   Sole Distributor<br>
                                   In Ireland
                               </h1>
                               <!-- <div class="position-absolute  translate-middle text-center carousel-slider">
                                   <button class="btn btn-order btn-lg">LOGIN FOR ORDER</button>
                               </div> -->
                           </div>
                       </div>

                       <div class="col-lg-6">
                           <div class="product-showcase mb-4 d-none d-lg-block">

                               <img src="<?php echo base_url('uploads/banner/' . $bannerimages['slider_banner_image']); ?>"
                                   alt="">

                           </div>
                       </div>
                   </div>
               </div>
           </section>

       </div>
   </section>