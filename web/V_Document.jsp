<%-- 
    Document   : V_Document
    Created on : Feb 24, 2023, 8:42:22 PM
    Author     : ajit
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title> fill Form </title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css">
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js">



  </script>
  <script src="validation.js"></script>
  <style>
      * {
            margin: 0;
            padding: 0;

        }

        header {
            position: static;
        }



        .head1 {
            background: #000;
            color: aliceblue;
            text-align: center;
            height: 25px;



        }

        .container-fluid h2 {
            /* background: rgba(33, 159, 212, 0.668); */
            text-shadow: 5px 5px 5px rgb(12, 12, 12);


            /* background: rgb(76, 125, 230); */
            text-align: center;
            /* border: 8px ridge rgb(217, 215, 215); */
            text-align: center;

            color: rgb(255, 255, 255);
            margin-top: 0px;
            display: inline-block;
            font-weight: 1000;


        }


  

    


        .topnav {
            /* overflow: hidden; */
            background-color: #e8e8e8;
            /* height: 5%; */


            /* border-radius: 15px; */


        }

        .topnav {
            /* overflow: hidden; */
            background-color: #e8e8e8;
            /* height: 5%; */


            /* border-radius: 15px; */


        }

        .topnav a {
            /* float: left; */
            display: block;
            color: black;
            font-weight: bolder;
            text-align: center;
            /* padding: 14px 16px; */
            text-decoration: none;
            font-size: 16px;
            padding:  10px;
        }

        .topnav a:hover {
            background-color: #ddd;
            color: rgb(46, 31, 31);
        }

        .topnav a.active {
            background-color: #2196F3;
            color: white;
        }

        .topnav .btn {
            width: 90px;
            float: right;
            padding: 4px;
            margin-top: 8px;
            margin-right: 5px;
            border: none;
            font-size: 17px;
        }

        .topnav .btn button {
            width: 60px;
            background: #2196F3;
            float: right;
            padding: 2px;
            margin-top: -15px;
            margin-right: 5px;
            border: none;
            font-size: 17px;
        }
        .firstmid{
            height: 80%;
        }

    @media screen and (max-width: 600px) {

      .topnav a,
      .topnav .btn {
        float: none;
        display: block;
        text-align: left;
        width: 100%;
        margin: 0;
        padding: 14px;
        border: none;
      }

      .topnav .btn {
        border: 1px solid rgb(29, 24, 24);
      }
    }

    .jambotron {


      background: rgb(124, 170, 137);
      padding: 20px
    }

    footer h1 {
      /* align-items: center; */
      /* text-align: center; */
      size: 20px;
      font-size: medium;
      /* padding-top: 5px; */
      color: #ffffff;
      background: #000;
      /* border-radius: 5px; */
      margin-bottom: 2px;
    }

    footer {
      /* position: fixed; */
      /* padding: 1px 1px 45px 10px; */
      bottom: 12px;
      width: 100%;
      /* Height of the footer*/
      height: 25px;
      background: rgb(0, 0, 0);
      padding-top: 5px;
      color: #ffffff;
      background: #000;
      /* align-self: center; */
      text-align: center;
      margin-top: 20px;

    }



    /* ::selection {
      background: #5d4bac;
      color: #fff;
    } */


    .wrapper {
      overflow: hidden;
      /* max-width: 390px; */
      width: 50vw;
      /* background: #fff; */
     background: #ADA996;  /* fallback for old browsers */
background: -webkit-linear-gradient(to right, #EAEAEA, #DBDBDB, #F2F2F2, #ADA996);  /* Chrome 10-25, Safari 5.1-6 */
background: linear-gradient(to right, #EAEAEA, #DBDBDB, #F2F2F2, #ADA996); /* W3C, IE 10+/ Edge, Firefox 16+, Chrome 26+, Opera 12+, Safari 7+ */

      margin-top: 20px;

      padding: 56px;
      margin-left: 22vw;
      border-radius: 5px;
      box-shadow: 0 1px 20px #000000;
      border: 2px solid black;
      margin-bottom: 20px;
    }

    .wrapper .title-text {
      overflow: hidden;
      display: flex;
      width: 200%;
    }

    .wrapper .title {
      width: 50%;
      font-size: 35px;
      font-weight: 600;
      text-align: center;
      /* transition: all 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55); */
    }

        /* ============ desktop view ============ */
        @media all and (min-width: 1000px) {
            .navbar .nav-item .dropdown-menu {
                display: none;
            }

            .navbar .nav-item:hover .nav-link {

            }

            .navbar .nav-item:hover .dropdown-menu {
                display: block;
            }

            .navbar .nav-item .dropdown-menu {
                margin-top: 0;
            }
        }

        /* ============ desktop view .end// ============ */
        .carousel{
            margin: 10px;
            /* height: 80%; */
            /* border-radius: 115px; */
            padding-top: 25px;
        }
        .ftag{
            margin: 20px;
            color: #d4351d;
            font-weight: 650;
        }
        .ftag1{
            margin: 20px;
            color: #1e4be2;
          text-decoration: solid;
          font-weight: 650;
        }
        .mainftag{
            margin: 0px;
            padding: 20px;
            padding-left: 50px;
            text-align: center;
            padding-top: 60px;
            font-weight: 1050;
          
        }
        .navbar-toggler-icon {
    background-color: #454343;
}


 .mains {
      background: #8c8b8b;
      padding: 20px;
    }

     .data_nav .active {
      border-radius: top 20px;
 background-color: #cedee9;
 color: white;
    }

    .data_nav li {

      border-radius: top 20px;
      
    }
    
    

    ::selection {
      box-shadow: 10px 5px 5px red;
      color: #fff;
    }


    .wrapper {
      overflow: hidden;
      /* max-width: 390px; */
      width: 50vw;
      /* background: #fff; */
       background: #ADA996;  /* fallback for old browsers */
background: -webkit-linear-gradient(to right, #EAEAEA, #DBDBDB, #F2F2F2, #ADA996);  /* Chrome 10-25, Safari 5.1-6 */
background: linear-gradient(to right, #EAEAEA, #DBDBDB, #F2F2F2, #ADA996); /* W3C, IE 10+/ Edge, Firefox 16+, Chrome 26+, Opera 12+, Safari 7+ */

      margin-top: 20px;

      padding: 56px;
      margin-left: 22vw;
      border-radius: 5px;
      box-shadow: 0 1px 20px #000000;
      border: 2px solid black;
      margin-bottom: 20px;
    }

    .wrapper .title-text {
      overflow: hidden;
      display: flex;
      width: 200%;
    }

    .wrapper .title {
      width: 50%;
      font-size: 35px;
      font-weight: 600;
      text-align: center;
      /* transition: all 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55); */
    }



    #signup:checked~.slider-tab {
      left: 50%;
    }

    #signup:checked~label.signup {
      color: #fff;
      cursor: default;
      user-select: none;
    }

    #signup:checked~label.login {
      color: #000;
    }

    #login:checked~label.signup {
      color: #000;
    }

    #login:checked~label.login {
      cursor: default;
      user-select: none;
    }

    .wrapper .form-container {
      width: 100%;
      overflow: hidden;
    }

    .form-container .form-inner {
      display: flex;
      width: 200%;
    }

    .form-container .form-inner form {
      width: 50%;
      transition: all 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55);
    }

    .form-inner form .field {
      height: 50px;
      width: 100%;
      margin-top: 20px;
    }

    .form-inner form .field input {
      height: 100%;
      width: 100%;
      outline: none;
      padding-left: 15px;
      border-radius: 5px;
      border: 1px solid lightgrey;
      border-bottom-width: 2px;
      border-right-width: 3px;
      font-size: 17px;
      transition: all 0.3s ease;
    }

    .form-inner form .field input[type="file"] {
      height: 80%;
      width: 100%;
      outline: none;
      text-align: center;
      padding-left: 15px;
      border-radius: 9px;
      border: 1px solid rgb(134, 89, 89);
      background: rgb(254, 254, 254);
      border-bottom-width: 2px;
      border-right-width: 3px;
      font-size: 17px;
      margin-bottom: 80px;
      /* transition: all 0.3s ease; */
    }

    .form-inner form .field input:focus {
      border-color: #403d3f;
      /* box-shadow: inset 0 0 3px #fb6aae; */
    }

    .form-inner form .field input::placeholder {
      color: #999;
      transition: all 0.3s ease;
    }

    form .field input:focus::placeholder {
      color: #b3b3b3;
    }

    .form-inner form .pass-link {
      margin-top: 5px;
    }

    .form-inner form .signup-link {
      text-align: center;
      margin-top: 30px;
    }

    .form-inner form .pass-link a,
    .form-inner form .signup-link a {
      color: #2300a0;
      text-decoration: none;
    }

    .form-inner form .pass-link a:hover,
    .form-inner form .signup-link a:hover {
      text-decoration: underline;
    }

    form .btn {
      height: 50px;
      width: 100%;
      border-radius: 5px;
      position: relative;
      overflow: hidden;
    }

    form .btn .btn-layer {
      height: 100%;
      width: 300%;
      position: absolute;
      left: -100%;
      top: -1%;
      /*background: -webkit-linear-gradient(right, #f31212, #ef1010, #210a0a, #f90b0b);*/
       background: #000046;  /* fallback for old browsers */
background: -webkit-linear-gradient(to right, #1CB5E0, #000046);  /* Chrome 10-25, Safari 5.1-6 */
background: linear-gradient(to right, #1CB5E0, #000046); /* W3C, IE 10+/ Edge, Firefox 16+, Chrome 26+, Opera 12+, Safari 7+ */

      border-radius: 5px;
      transition: all 1.4s ease;
      ;
    }

    form .btn:hover .btn-layer {
      left: 0;

    }

    form .btn input[type="submit"] {
      height: 100%;

      width: 100%;
      z-index: 1;
      position: relative;
      background: none;
      border: none;
      color: #fff;
      padding-left: 0;
      border-radius: 5px;
      font-size: 20px;
      font-weight: 500;
      cursor: pointer;
    }

    .form-inner form .textaread {
      height: 200%;
      width: 100%;
      outline: none;
      padding-left: 15px;
      border-radius: 5px;
      border: 1px solid lightgrey;
      border-bottom-width: 2px;
      border-right-width: 3px;
      font-size: 17px;
      transition: all 0.3s ease;
    }

    input {


      outline: none;
      /*padding-left: 15px;*/
      border-radius: 5px;
      border: 1px solid black;
      border-bottom-width: 2px;
      border-right-width: 3px;
      font-size: 17px;
      transition: all 0.3s ease;
      /*margin-left: 20px;*/
    }

    input {

      outline: none;
      /*padding-left: 15px;*/
      border-radius: 5px;
      border: 1px solid rgb(218, 208, 228);
      border-bottom-width: 2px;
      border-right-width: 3px;
      font-size: 17px;
      transition: all 0.3s ease;
      /* margin-left: 20px; */
    }

    .mains {
      background: #8c8b8b;
      padding: 20px;
    }

   

    .data_nav li {

      border-radius: top 20px;
      ;
    }
    .form-select {
   
   
    line-height: 1.2;
    width: 99%;
    box-shadow: 1px 1px 5px rgb(44, 33, 33);
   
}
    
  </style>
</head>

<body  style="color: black">
    <header>
        <%@include  file="clientlogin_header.jsp" %>

      <div style="padding-left:16px;  padding-top: 130px">
        <div class="data_nav">

          <ul class="nav justify-content-center">
              
               
          
            <li class="nav-item">
              <a class="nav-link " href="V_Profile.jsp">Policy Holder Details</a>
            </li>

           

            <li class="nav-item">
              <a class="nav-link " href="Vechicle.jsp">Vechical Details</a>
            </li>

            <li class="nav-item">
              <a class="nav-link active" href="V_Document.jsp">Document Upload</a>
            </li>

            <li class="nav-item">
              <a class="nav-link " href="V_Nominiee.jsp">

                Nominee</a>
            </li>
           
          </ul>
        </div>
        <!-- main coding -->
        <div class="mains">
            <div class="wrapper jambotron">
                    <div class="title-text">
                      <div class="title login">
                       Vechicle Document</div>

                    </div>
                    <div class="form-container">

                    </div>
                    <div class="form-inner">
                      <form action="V_Document" method="POST" class="login">
                       
                          <h6>

                            <label for=""> 1st Document Name :</label>
                          </h6>
                         
                        <div class="field">
                        
                          <div class=" selection">
                            <select class="form-select form-select-lg mb-3 "name="txt_Document_Name1"  aria-label=".form-select-lg example">
                                <option selected hidden="">--select--</option>
                              <option >Registration Certificate</option>
                              <option >Pollution Test Certificate</option>
                              
                            </select>
                          </div>
                        
            
                        </div>

                        <div class="field">
                          <h6>

                            <label for=""> Upload 1st document :</label>
                          </h6>
                            <input type="file"name="txt_document1" placeholder="" required>
                        </div>
                      

                        <div class="field">
                          <h6>
                            <br>
                            <label for=""> 2nd document Name :</label>
                          </h6>
                          <div class=" selection">
                              <select class="form-select form-select-lg mb-3 " name="txt_Document_Name2" aria-label=".form-select-lg example">
                                  <option selected hidden="">--select--</option>
                              <option >Aadhar Card </option>
                               <option >Pan Card</option>                            
                              <option >Voter Id</option>
                            </select>
                          </div>
                        </div>

                        <div class="field">
                          <h6>
                            <br>
                          <br>

                            <label for=""> Upload 2nd document :</label>
                          </h6>
                            <input type="file" name="txt_Document2" placeholder=" " required>
                        </div>
                        <br>
                        <div class="field">
                          <h6>
                            <br>

                            <label for="ID"> sign Image :</label>
                          </h6>
                            <input type="file" name="txt_Sign" placeholder=" " required>
                        </div>
                        <div class="field">
                          <h6>
                            <br>

                            <label for="ID"> license :</label>
                          </h6>
                            <input type="file" name="license" placeholder="License" required>
                        </div>

                        <br>
                        <br>
                        <div class="row">
                            <div class="col-1"></div>
                            <div class="col-3">
                        <div class="field btn">
                          <div class="btn-layer">
                          </div>
                          <!--<input type="submit"  onclick="history.back()"  value=" Back">-->
                          <a  onclick="history.back()" value="Back"class="btn btn" href="Vechicle.jsp" role="button"><h5 style="color: white">Back</h5></a>

                        </div>
                                </div>
                           
                        <div class="col-4"></div>
                             <div class="col-3">
                        <div class="field btn">
                          <div class="btn-layer">
                          </div>
                            <input type="submit" id="button1" name="btn1" value="Next">
                        </div></div>
                             <div class="col-1">
</div> </div>
                      </form>

                    </div>
                  </div>
                  </div>




        </div>



      </div>
      <footer>
        <h1> </h1>
      </footer>



    </div>
  </header>












 
  


</body>

</html>