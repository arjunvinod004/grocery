 // Navbar scroll effect
        window.addEventListener('scroll', function() {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }
        });

        document.addEventListener('DOMContentLoaded', function() {
            const carousel = new bootstrap.Carousel('#heroCarousel', {
                interval: 5000,
                wrap: true,
                touch: true,
                autoplay: true
            });
        });


//1. increment and decrement function

$('.qty-btn-minimal').click(function () {
    var $button = $(this);
    var $display = $button.parent().find('.qty-display-minimal');
    var oldValue = parseInt($display.text()) || 1; // fallback to 1 if not a number
    var newVal;
    if ($button.hasClass('increment')) {
        newVal = oldValue + 1;
    } else {
        newVal = oldValue > 1 ? oldValue - 1 : 1;
    }

    $display.text(newVal);
});



      document.addEventListener('DOMContentLoaded', function() {
            const logoTrack = document.querySelector('.logo-track');
            const logoSlider = document.querySelector('.logo-carousel');
            
            // Pause on hover (desktop)
            logoSlider.addEventListener('mouseenter', () => {
                logoTrack.style.animationPlayState = 'paused';
            });
            
            logoSlider.addEventListener('mouseleave', () => {
                logoTrack.style.animationPlayState = 'running';
            });
            
            // Click to pause/play (mobile friendly)
            logoSlider.addEventListener('click', () => {
                if (logoTrack.style.animationPlayState === 'paused') {
                    logoTrack.style.animationPlayState = 'running';
                } else {
                    logoTrack.style.animationPlayState = 'paused';
                }
            });
            
            // CTA Button functionality
            document.querySelector('.cta-button').addEventListener('click', function() {
                // Add ripple effect
                this.style.transform = 'scale(0.95)';
                setTimeout(() => {
                    this.style.transform = 'translateY(-3px)';
                }, 150);
                
                // Show alert (replace with actual functionality)
                setTimeout(() => {
                    alert('Order functionality would be implemented here!\n\nThis would typically:\n• Open a product catalog\n• Redirect to order form\n• Show contact information');
                }, 300);
            });
            
            // Add scroll animation trigger
            const observerOptions = {
                threshold: 0.1,
                rootMargin: '0px 0px -50px 0px'
            };
            
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.animationPlayState = 'running';
                    }
                });
            }, observerOptions);
            
            observer.observe(logoSlider);
        });