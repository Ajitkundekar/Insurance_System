<%-- 
    Document   : header_admin
    Created on : Apr 8, 2023, 5:10:03 PM
    Author     : ajit
--%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <title></title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="Free HTML Templates" name="keywords">
    <meta content="Free HTML Templates" name="description">

    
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
        <link href="css/style.css" rel="stylesheet"></head>

<body style=" color: black">
    <!-- Spinner Start -->
    <div id="spinner" class="show bg-white position-fixed translate-middle w-100 vh-100 top-50 start-50 d-flex align-items-center justify-content-center">
        <div class="spinner"></div>
    </div>
    <!-- Spinner End -->


    <!-- Topbar Start -->
    <div class="container-fluid bg-dark px-5 d-none d-lg-block">
        <div class="row gx-0">
            <div class="col-lg-8 text-center text-lg-start mb-2 mb-lg-0">
                <div class="d-inline-flex align-items-center" style="height: 45px;">
                    <small class="me-3 text-light"><i class="fa fa-map-marker-alt me-2"></i>Kadgoan Road Gadhinglaj Pin-416509</small>
                        <small class="me-3 text-light"><i class="fa fa-phone-alt me-2"></i>+91 9325722277</small>
                        <small class="text-light"><i class="fa fa-envelope-open me-2"></i>anilchothe56@gmail.com</small>
                   </div>
            </div>
<!--            <div class="col-lg-4 text-center text-lg-end">
                <div class="d-inline-flex align-items-center" style="height: 45px;">
                    <a class="btn btn-sm btn-outline-light btn-sm-square rounded-circle me-2" href=""><i class="fab fa-twitter fw-normal"></i></a>
                    <a class="btn btn-sm btn-outline-light btn-sm-square rounded-circle me-2" href=""><i class="fab fa-facebook-f fw-normal"></i></a>
                    <a class="btn btn-sm btn-outline-light btn-sm-square rounded-circle me-2" href=""><i class="fab fa-linkedin-in fw-normal"></i></a>
                    <a class="btn btn-sm btn-outline-light btn-sm-square rounded-circle me-2" href=""><i class="fab fa-instagram fw-normal"></i></a>
                    <a class="btn btn-sm btn-outline-light btn-sm-square rounded-circle" href=""><i class="fab fa-youtube fw-normal"></i></a>
                </div>
            </div>-->
        </div>
    </div>
    <!-- Topbar End -->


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
                    <a href="admin_home.jsp" class="nav-item nav-link ">Home</a>
                    <a href="list_client.jsp" class="nav-item nav-link">Client </a>
                    <!-- <a href="service.html" class="nav-item nav-link">Services</a> -->
                    <div class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">Add</a>
                        <div class="dropdown-menu m-0">
                            <a href="add_car_Policy.jsp" class="dropdown-item"> vechicle Policy</a>
                            <a href="add_home_Policy.jsp" class="dropdown-item"> Home Policy</a>
                            <a href="add_health_Policy.jsp" class="dropdown-item"> Health Policy</a>

                        </div>
                    </div>
                    <div class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">All Policy's </a>
                        <div class="dropdown-menu m-0">
                            <a href="new_list_car.jsp" class="dropdown-item">Car Policy's</a>
                            <a href="list_home_policy.jsp" class="dropdown-item">Home Policy's </a>
                            <a href="list_health_policy.jsp" class="dropdown-item">Health Policy's </a>
                          
                        </div>
                    </div>
                    <div class="nav-item dropdown">
                        <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">Sale Policy's </a>
                        <div class="dropdown-menu m-0">
                            <a href="list_buy_car_policy.jsp" class="dropdown-item">Car Policy's</a>
                            <a href="list_buy_home_policy.jsp" class="dropdown-item">Home Policy's </a>
                            <a href="list_buy_health_policy.jsp" class="dropdown-item">Health Policy's </a>
                          
                        </div>
                    </div>
                    <!--<a href="contact.html" class="nav-item nav-link">Buy Policy's</a>-->
                    <!--<a href="contact.html" class="nav-item nav-link">Document check </a>-->
                    <!--<a href="contact.html" class="nav-item nav-link">Renew Policy's &emsp;</a>--> 
                </div>
                  
                <a href="index.jsp" class="btn btn-primary"><input type="submit" class="btn btn-primary" name="Update" value="Logout" onclick="preventBack()" ></a>

<script>//
//  function preventBack(){window.history.forward();}
//  setTimeout("preventBack()", 0);
//  window.onunload=function(){null};
//</script>
            </div>
        </nav>
    </div>
<!--        <div class="offcanvas offcanvas-end" tabindex="-1" id="offcanvasRight" aria-labelledby="offcanvasRightLabel">
  <div class="offcanvas-header">
    <h5 id="offcanvasRightLabel"> Profile</h5>
    <button type="button" class="btn-close text-reset" data-bs-dismiss="offcanvas" aria-label="Close"></button>
  </div>
  <div class="offcanvas-body">
    ...
  </div>
</div>-->
        
    <!-- Navbar End -->
<!--
    <div class="row">
        <div class="col-1"></div>
        <div class="col-10"> <div id="carouselExampleDark" class="carousel carousel-dark slide">
            <div class="carousel-indicators">
                <button type="button" data-bs-target="#carouselExampleDark" data-bs-slide-to="0" class="active"
                        aria-current="true" aria-label="Slide 1"></button>
                <button type="button" data-bs-target="#carouselExampleDark" data-bs-slide-to="1"
                        aria-label="Slide 2"></button>
                <button type="button" data-bs-target="#carouselExampleDark" data-bs-slide-to="2"
                        aria-label="Slide 3"></button>
            </div>
            <div class="carousel-inner">
                <div class="carousel-item active" data-bs-interval="500">
                    <img src="img/85654236-home-insurance-background.jpg" style=" height: 200; width: 100;"
                         class="d-block w-100" alt="...">
                    <div class="carousel-caption d-none d-md-block">
                        <h4>First slide label</h4>
                        <p>Some representative placeholder content for the first slide.</p>
                    </div>
                </div>
                <div class="carousel-item" data-bs-interval="500">
                    <img src="img/insurance-services-concept-abstract-3d-sphere-globe-with-icons-hand_127544-1099.jpg" class="d-block w-100"  style=" height: 200; width: 200;"
                         alt="...">
                    <div class="carousel-caption d-none d-md-block">
                        <h5>Second slide label</h5>
                        <p>Some representative placeholder content for the second slide.</p>
                    </div>
                </div>
                <div class="carousel-item">
                    <img src="img/download.jpg" class="d-block w-100" alt="...">
                    <div class="carousel-caption d-none d-md-block">
                        <h5>Third slide label</h5>
                        <p>Some representative placeholder content for the third slide.</p>
                    </div>
                </div>
            </div>
            <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleDark"
                    data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleDark"
                    data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
        </div></div>
        <div class="col-1"></div>
    </div>
-->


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