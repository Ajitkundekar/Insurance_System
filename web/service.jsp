<%-- 
    Document   : service
    Created on : May 2, 2023, 11:50:59 PM
    Author     : ajit
--%>

<!-- <%-- 
    Document   : clientlogin
    Created on : Feb 20, 2023, 7:23:28 PM
    Author     : ajit
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%> -->
<!DOCTYPE html>
<html lang="en">

    <head>
    <meta charset="utf-8">
    <title>Insurance System</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="Free HTML Templates" name="keywords">
    <meta content="Free HTML Templates" name="description">

    <!-- Favicon -->
    <link href="img/favicon.ico" rel="icon">

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&family=Rubik:wght@400;500;600;700&display=swap" rel="stylesheet">

    <!-- Icon Font Stylesheet -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Libraries Stylesheet -->
    <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="lib/animate/animate.min.css" rel="stylesheet">

    <!-- Customized Bootstrap Stylesheet -->
    <link href="css/bootstrap.min.css" rel="stylesheet">

    
        <script src="validation.js"></script>
       

        <!-- Template Stylesheet -->
        <link href="css/style.css" rel="stylesheet">
        <style>
            * {
                margin: 0;
                padding: 0;

            }



        </style>
    </head>

    <body>
        <header>


             <!-- Navbar & Carousel Start -->
    <div class="container-fluid position-relative p-0">
        <nav class="navbar navbar-expand-lg navbar-dark px-1 py-2  py-lg-0 ass">
            <a href="index.html" class="navbar-brand p-0">
                <img
            class="img-fluid me-3"
            src="img/icon/icon-02-primary.png"
            alt=""
          /> 
              <a href="" class="navbar-brand d-flex align-items-center">
        <h3 class="m-0">
           <i>Rajvardhan Insurance <br>&emsp;&emsp;Services</i>
        </h3>
     
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                <span class="fa fa-bars"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarCollapse">
                <div class="navbar-nav ms-auto py-0">
                    <a href="index.jsp" class="nav-item nav-link ">Home</a>
                    <a href="about.jsp" class="nav-item nav-link">About</a>
                     <a href="service.jsp" class="nav-item nav-link active">Services</a> 
                   
                    
                     <a href="Contact_us.jsp" class="nav-item nav-link">Contact</a>
                </div>
                  
                    <div  class=" btn">          <a class="btn btn-primary" href="signin.jsp" role="button">Signin</a>
        </div>
            </div>
        </nav>
         
             <div class="container-fluid bg-primary py-5 bg-header" style="margin-bottom: 90px;">
            <div class="row py-5">
                <div class="col-12 pt-lg-5 mt-lg-5 text-center">
                    <h1 class="display-4 text-white animated zoomIn">Services</h1>
                    <a href="" class="h5 text-white">Home</a>
                    <i class="far fa-circle text-white px-2"></i>
                    <a href="" class="h5 text-white">Services</a>
                </div>
            </div>
        </div>
    </div>
              
                <!-- Navbar & Carousel End -->




                <!-- Service Start -->
                <div class="container-fluid py-5 wow fadeInUp" data-wow-delay="0.1s">
                    <div class="container py-5">
                        <div class="section-title text-center position-relative pb-3 mb-5 mx-auto" style="max-width: 600px;">
                            <h5 class="fw-bold text-primary text-uppercase">Our Services</h5>
                            <h1 class="mb-0">Best Insurance Services For Our Clients</h1>
                        </div>
                        <div class="row g-5">
                            <div class="col-lg-4 col-md-6 wow zoomIn" data-wow-delay="0.3s">
                                <div class="service-item bg-light rounded d-flex flex-column align-items-center justify-content-center text-center">
                                    <div class="flex-shrink-0 bg-primary rounded-end me-4">
                                        <img
                                            class="img-fluid"
                                            src="img/icon/icon-01-light.png"
                                            alt=""
                                            />
                                    </div>
                                    <h4 class="mb-3">Health Insurance</h4>
                                    <p class="m-0">Provide best Health Insurance plane to our client according to Their need .for more information go Forward..</p>
<!--                                    <a class="btn btn-lg btn-primary rounded" href="">
                                        <i class="bi bi-arrow-right"></i>
                                    </a>-->
                                    <a class="btn btn-lg btn-primary rounded" style="width: 100px"href="signin.jsp">
                                        <i class=" bi-arrow-right" > </i>
                                    </a>
                                </div>
                            </div>
                           
                            <div class="col-lg-4 col-md-6 wow zoomIn" data-wow-delay="0.6s"style="border-color:2px soild black">
                                <div class="service-item bg-light rounded d-flex flex-column align-items-center justify-content-center text-center">
                                    <div class=" flex-shrink-0 bg-primary rounded-end me-4"  >
                                       <img
                                            class="img-fluid"
                                            src="img/icon/icon-08-light.png"
                                            alt=""
                                            />
                                    </div>
                                     <h4 class="mb-3">Vehicle Insurace</h4>
                                    <p class="m-0">Provide best Vehicle Insurance Plane to our client According To Their need.for more information go Forward..</p>
                                     <a class="btn btn-lg btn-primary rounded" href="signin.jsp">
                                        <i class=" bi-arrow-right" > </i>
                                    </a>
                                </div>
                            </div>
                            <div class="col-lg-4 col-md-6 wow zoomIn" data-wow-delay="0.9s"style="border-color:2px soild black">
                                <div class="service-item bg-light rounded d-flex flex-column align-items-center justify-content-center text-center">
                                    <div class=" flex-shrink-0 bg-primary rounded-end me-4"  >
                                        <img
                                            class="img-fluid"
                                            src="img/icon/icon-05-light.png"
                                            alt=""
                                            />
                                    </div>
                                    <h4 class="mb-3">Home Insurance</h4>
                                    <p class="m-0">Provide best Home Insurance Plane to our client According To Their need.for more information go Forward..</p>
                                    <a class="btn btn-lg btn-primary rounded" href="signin.jsp">
                                        <i class=" bi-arrow-right" > </i>
                                    </a>
                                </div>
                            </div>
                            <div class="col-lg-4 col-md-6 wow zoomIn" data-wow-delay="0.3s">
                                <div class="service-item bg-light rounded d-flex flex-column align-items-center justify-content-center text-center">
                                    <div
                  class=" flex-shrink-0 bg-primary rounded-end me-4"
                >
                  <img
                    class="img-fluid"
                    src="img/icon/icon-07-light.png"
                    alt=""
                  />
                </div>
                                    <h4 class="mb-3">Business Insurance</h4>
                                    <p class="m-0">Provide best Business Insurance Plane to our client According To Their need</p>
<!--                                    <a class="btn btn-lg btn-primary rounded" href="">
                                        <i class="bi bi-arrow-right"></i>
                                    </a>-->
                                        <a class="btn btn-lg btn-primary rounded" href="signin.jsp">
                                            <i class=" bi-arrow-right" ></i>
                                    </a>
                                </div>
                            </div>
                            <div class="col-lg-4 col-md-6 wow zoomIn" data-wow-delay="0.6s">
                                <div class="service-item bg-light rounded d-flex flex-column align-items-center justify-content-center text-center">
                                    <div class="service-icon">
                                        <i class="fa fa-search text-white"></i>
                                    </div>
                                    <h4 class="mb-3">Travaling Insurace</h4>
                                    <p class="m-0">Provide best Travaling Insurance Plane to our client According To Their need</p>
                                   <a class="btn btn-lg btn-primary rounded"href="signin.jsp">
                                        <i class=" bi-arrow-right" > </i>
                                    </a>
                                </div>
                            </div>
                            <div class="col-lg-4 col-md-6 wow zoomIn" data-wow-delay="0.9s">
                                <div class="position-relative bg-primary rounded h-100 d-flex flex-column align-items-center justify-content-center text-center p-5">
                                    <h3 class="text-white mb-3">Call Us For Quote</h3>
                                    <p class="text-white mb-3"></p>
                                    <h2 class="text-white mb-0">+91 9325722277</h2>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Service End -->


               




                <!-- Testimonial Start -->
                <div class="container-fluid py-5 wow fadeInUp" data-wow-delay="0.1s">
                    <div class="container py-5">
                        <div class="section-title text-center position-relative pb-3 mb-4 mx-auto" style="max-width: 600px;">
                            <h5 class="fw-bold text-primary text-uppercase">Testimonial</h5>
                            <h1 class="mb-0">What Our Clients Say About Our Services</h1>
                        </div>
                        <div class="owl-carousel testimonial-carousel wow fadeInUp" data-wow-delay="0.6s">
                            <div class="testimonial-item bg-light my-4">
                                <div class="d-flex align-items-center border-bottom pt-5 pb-4 px-5">
                                    <img class="img-fluid rounded" src="img/testimonial-1.jpg" style="width: 60px; height: 60px;" >
                                    <div class="ps-4">
                                        <h4 class="text-primary mb-1"> Parag Lele</h4>
                                        <small class="text-uppercase"></small>
                                    </div>
                                </div>
                                <div class="pt-4 pb-5 px-5">
                                    The service provided by the Rajvardhan Financial Services are extremely helpful in making right choice overall i had good experience with Rajvardhan financial Insurance 
                                </div>
                            </div>
                            <div class="testimonial-item bg-light my-4">
                                <div class="d-flex align-items-center border-bottom pt-5 pb-4 px-5">
                                    <img class="img-fluid rounded" src="img/team-2.jpg" style="width: 60px; height: 60px;" >
                                    <div class="ps-4">
                                        <h4 class="text-primary mb-1">Neha Jain</h4>
                                        <small class="text-uppercase"></small>
                                    </div>
                                </div>
                                <div class="pt-4 pb-5 px-5">
                                    You are doing grate job .Proud to be a customer of Rajvardhan Financial Services
                                </div>
                            </div>
                            <div class="testimonial-item bg-light my-4">
                                <div class="d-flex align-items-center border-bottom pt-5 pb-4 px-5">
                                    <img class="img-fluid rounded" src="img/testimonial-3.jpg" style="width: 60px; height: 60px;" >
                                    <div class="ps-4">
                                        <h4 class="text-primary mb-1">prathamesh patil</h4>
                                        <small class="text-uppercase"></small>
                                    </div>
                                </div>
                                <div class="pt-4 pb-5 px-5">
                                    Very simple to use  friendly website
                                </div>
                            </div>
                            <div class="testimonial-item bg-light my-4">
                                <div class="d-flex align-items-center border-bottom pt-5 pb-4 px-5">
                                    <img class="img-fluid rounded" src="img/team-3.jpg" style="width: 60px; height: 60px;" >
                                    <div class="ps-4">
                                        <h4 class="text-primary mb-1">Chetan </h4>
                                        <small class="text-uppercase"></small>
                                    </div>
                                </div>
                                <div class="pt-4 pb-5 px-5">
                                    i did not even need help from an agent! This is very good!  
                                    
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
              




 

                <!-- Footer Start -->
                <div class="container-fluid bg-dark text-light mt-5 wow fadeInUp" data-wow-delay="0.1s">
                    <div class="container">
                        <div class="row gx-5">
                            <div class="col-lg-4 col-md-6 footer-about">
                                <div class="d-flex flex-column align-items-center justify-content-center text-center h-100 bg-primary p-4">
                                    <a href="index.html" class="navbar-brand">
                                        <h1 class="m-0 text-white"><i class="fa fa-user-tie me-2"></i>Rajvardhan <br>Financial Services</h1>
                                    </a>
                                    <p class="mt-3 mb-4">Har Family Hogi Insured </p>
<!--                                    <form action="">
                                        <div class="input-group">
                                            <input type="text" class="form-control border-white p-3" placeholder="Your Email">
                                            <button class="btn btn-dark">Sign Up</button>
                                        </div>
                                    </form>-->
                                </div>
                            </div>
                            
                          
                            <div class="col-lg-8 col-md-6">
                                <div class="row gx-5">
                                    <div class="col-lg-4 col-md-12 pt-5 mb-5">
                                        <div class="section-title section-title-sm position-relative pb-3 mb-4">
                                            <h3 class="text-light mb-0">Get In Touch</h3>
                                        </div>
                                        <div class="d-flex mb-2">
                                            <i class="bi bi-geo-alt text-primary me-2"></i>
                                            <p class="mb-0">Kadgoan Road Gadhinglaj Pin-416509</p>
                                        </div>
                                        <div class="d-flex mb-2">
                                            <i class="bi bi-envelope-open text-primary me-2"></i>
                                            <p class="mb-0">anilchothe56@gmail.com</p>
                                        </div>
                                        <div class="d-flex mb-2">
                                            <i class="bi bi-telephone text-primary me-2"></i>
                                            <p class="mb-0">+91 9325722277</p>
                                        </div>
                                        <div class="d-flex mt-4">
                                            <a class="btn btn-primary btn-square me-2" href="#"><i class="fab fa-twitter fw-normal"></i></a>
                                            <a class="btn btn-primary btn-square me-2" href="#"><i class="fab fa-facebook-f fw-normal"></i></a>
                                            <a class="btn btn-primary btn-square me-2" href="#"><i class="fab fa-linkedin-in fw-normal"></i></a>
                                            <a class="btn btn-primary btn-square" href="#"><i class="fab fa-instagram fw-normal"></i></a>
                                        </div>
                                    </div>
                                    <div class="col-lg-4 col-md-12 pt-0 pt-lg-5 mb-5">
                                        <div class="section-title section-title-sm position-relative pb-3 mb-4">
                                            <h3 class="text-light mb-0">Quick Links</h3>
                                        </div>
                                        <div class="link-animated d-flex flex-column justify-content-start">
                                            <a class="text-light mb-2" href="#"><i class="bi bi-arrow-right text-primary me-2"></i>Home</a>
                                            <a class="text-light mb-2" href="#"><i class="bi bi-arrow-right text-primary me-2"></i>About Us</a>
                                            <a class="text-light mb-2" href="#"><i class="bi bi-arrow-right text-primary me-2"></i>Our Services</a>
                                            <a class="text-light" href="#"><i class="bi bi-arrow-right text-primary me-2"></i>Contact Us</a>
                                        </div>
                                    </div>
                                    <div class="col-lg-4 col-md-12 pt-0 pt-lg-5 mb-5">
                                        <div class="section-title section-title-sm position-relative pb-3 mb-4">
                                            <h3 class="text-light mb-0">Popular Links</h3>
                                        </div>
                                        <div class="link-animated d-flex flex-column justify-content-start">
                                            <a class="text-light mb-2" href="#"><i class="bi bi-arrow-right text-primary me-2"></i>Home</a>
                                            <a class="text-light mb-2" href="#"><i class="bi bi-arrow-right text-primary me-2"></i>About Us</a>
                                            <a class="text-light mb-2" href="#"><i class="bi bi-arrow-right text-primary me-2"></i>Our Services</a>
                                            <a class="text-light" href="#"><i class="bi bi-arrow-right text-primary me-2"></i>Contact Us</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="container-fluid text-white" style="background: #061429;">
                    <div class="container text-center">
                        <div class="row justify-content-end">
                            <div class="col-lg-8 col-md-6">
                                <div class="d-flex align-items-center justify-content-center" style="height: 75px;">
                                    <p class="mb-0">&copy; <a class="text-white border-bottom" href="#">Rajvardhan Financial Services</a>. All Rights Reserved. 

                                        <!--/*** This template is free as long as you keep the footer author’s credit link/attribution link/backlink. If you'd like to use the template without the footer author’s credit link/attribution link/backlink, you can purchase the Credit Removal License from "https://htmlcodex.com/credit-removal". Thank you for your support. ***/-->
                                        Designed by <a class="text-white border-bottom" href="https://htmlcodex.com">AK</a></p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Footer End -->


                <!-- Back to Top -->
                <a href="#" class="btn btn-lg btn-primary btn-lg-square rounded back-to-top"><i class="bi bi-arrow-up"></i></a>


                <!-- JavaScript Libraries -->
                <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
                <script src="lib/wow/wow.min.js"></script>
                <script src="lib/easing/easing.min.js"></script>
                <script src="lib/waypoints/waypoints.min.js"></script>
                <script src="lib/counterup/counterup.min.js"></script>
                <script src="lib/owlcarousel/owl.carousel.min.js"></script>

                <!-- Template Javascript -->
                <script src="js/main.js"></script>
                </body>

                </html>
        </header>


        <script type="text/javascript">
            document.getElementById("button1").onclick = function () {
                location.href = "check_car_policy.jsp";
            };
    
            document.getElementById("button2").onclick = function () {
                location.href = "check_home_policy.jsp";
            };
            document.getElementById("button3").onclick = function () {
                location.href = "check_health_policy.jsp";
            };
        </script>


    </body>

</html>