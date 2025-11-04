<%-- 
    Document   : signin
    Created on : Feb 20, 2023, 9:31:11 AM
    Author     : ajit
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>sign_in </title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js">






    </script>
     
    <script src="validation.js"></script>
    <style>
        * {
            margin: 0;
            padding: 0;

        }
      
        



        .head1 {
            background: #000;
            color: aliceblue;
            text-align: center;
            height: 25px;



        }

        .head2 h2 {
            background: rgba(33, 159, 212, 0.668);
            text-shadow: 2px 2px 2px rgb(12, 12, 12);

            background: white;
            text-align: center;
            /* border: 8px ridge rgb(217, 215, 215); */


            color: black;
            margin-top: 0px;
            display: inline-block;


        }



        .head2 {
            /* background: rgba(205, 83, 83, 0.668); */



            background: white;
            text-align: center;
            width: 98vw;
            border: 2px solid;
            /* margin-top: 12px; */
            box-shadow: 13px 9px 6px rgb(46, 44, 44);
            ;
            display: inline-block;
            height: 40px;


        }


        .topnav {
            overflow: hidden;
            background-color: #e9e9e9;
            margin-bottom: 26px;
            margin-top: 15px;
            border-radius: 15px;
        }

        .topnav a {
            float: left;
            display: block;
            color: black;
            text-align: center;
            padding: 14px 16px;
            text-decoration: none;
            font-size: 17px;
        }

        .topnav a:hover {
            background-color: #ddd;
            color: black;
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
            width: 70px;
            float: right;
            padding: 2px;
            margin-top: 0px;
            margin-right: 5px;
            border: none;
            font-size: 17px;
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

        footer h1 {
            align-items: center;
            text-align: center;
            size: 20px;
            font-size: medium;
            padding-top: 5px;
            color: #ffffff;
            background: #000;
            border-radius: 5px;
        }



        ::selection {
            background: #fa4299;
            color: #fff;
        }

        .wrapper {
            overflow: hidden;
            z-index: 2;
            /* max-width: 390px; */
            width: 500px;
        background: #ADA996;  /* fallback for old browsers */
background: -webkit-linear-gradient(to right, #EAEAEA, #DBDBDB, #F2F2F2, #ADA996);  /* Chrome 10-25, Safari 5.1-6 */
background: linear-gradient(to right, #EAEAEA, #DBDBDB, #F2F2F2, #ADA996); /* W3C, IE 10+/ Edge, Firefox 16+, Chrome 26+, Opera 12+, Safari 7+ */

   

            padding: 2%;
            margin-left: 20vw;
            
            border-radius: 5px;
            box-shadow: 0 1px 20px #000000;
            border: 2px solid black;
            margin-bottom: 20px;
            margin-top: 1%;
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
            transition: all 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55);
        }

        .wrapper .slide-controls {
            position: relative;
            display: flex;
            height: 50px;
            width: 100%;
            overflow: hidden;
            margin: 30px 0 10px 0;
            justify-content: space-between;
            border: 1px solid lightgrey;
            border-radius: 5px;
        }

        .slide-controls .slide {
            height: 100%;
            width: 100%;
            color: #fff;
            font-size: 18px;
            font-weight: 500;
            text-align: center;
            line-height: 48px;
            cursor: pointer;
            z-index: 1;
            transition: all 0.6s ease;
        }

        .slide-controls label.signup {
            color: #000;
        }

        .slide-controls .slider-tab {
            position: absolute;
            height: 100%;
            width: 50%;
            left: 0;
            z-index: 0;
            border-radius: 5px;
            /*background: -webkit-linear-gradient(left, #74d0d3, rgb(181, 7, 7));*/
        background: #000046;  /* fallback for old browsers */
background: -webkit-linear-gradient(to right, #1CB5E0, #000046);  /* Chrome 10-25, Safari 5.1-6 */
background: linear-gradient(to right, #1CB5E0, #000046); /* W3C, IE 10+/ Edge, Firefox 16+, Chrome 26+, Opera 12+, Safari 7+ */

            transition: all 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55);
        }

        input[type="radio"] {
            display: none;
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
    </style>
</head>

<body>
    <header>

      
 <div class="container">
            <!--<div style="padding-left:16px">-->

                <div class="signup jambotron">

                    <div class="wrapper jambotron">
                         <div class="row">
                            <div class="col-11"></div>
                            <div class="col-1">               
                                <button type="button"   onclick = "window.location.href='index.jsp'"; class="btn-close" aria-label="Close"></button>
                            </div>
                        </div>
                        <div class="title-text">
                            <div class="title login">
                               Client Login </div>
                            <div class="title signup">
                               Admin Login </div>
                        </div>
                        <div class="form-container">
                            <div class="slide-controls">
                                <input type="radio" name="slide" id="login" checked>
                                <input type="radio" name="slide" id="signup">
                                <label for="login" class="slide login">Client</label>
                                <label for="signup" class="slide signup">Admin</label>
                                <div class="slider-tab">
                                </div>
                            </div>
                            <div class="form-inner">
                                <form action="Client_Signin" method="POST" class="login">
                                    <div class="field">
                                        <span> Email:</span>
                                        <input type="email" placeholder="Email Address"  name="txt_Email"required >
                                    </div>
                                    <div class="field">
                                         <span> Password:</span>
                                         <input type="password" placeholder="Password" name="txt_Password" required onkeypress="javascript:return isAlphanumric(event)" maxlength="12" >
                                     
                                    </div>
                                    <div class="pass-link">
                                           <br>
                                           <a href="client_forgot_password.jsp">Forgot password?</a>
                                    </div>
                                    <div class="field btn">
                                        <div class="btn-layer">
                                        </div>
                                        <input type="submit" name="txt_Login" value="Login">
                                    </div>
                                    <div class="signup-link">
                                        Not a member? <a href="signup.jsp">Signup now</a></div>
                                </form>
                                <form action="signinAdmin" method="POST" class="signup">
                                    <div class="field">
                                         <span> Email:</span>
                                         <input type="email" name="txt_Email" placeholder="Email Address" required>
                                    </div>
                                   
                                    <div class="field">
                                         <span> Password:</span>
                                         <input type="password"  name="txt_Password"placeholder="Password" maxlength="12" required >
                                    </div>
                                     <div class="field">
                                         <span> Key:</span>
                                         <input type="key" name="txt_Key" placeholder="Enter Key" required>
                                    </div>
                                       <div class="pass-link">
                                           <br>
                                           <a href="Forgot_password.jsp">Forgot password?</a>
                                    </div>

                                    <div class="field btn">
                                        <div class="btn-layer">
                                        </div>
                                        <input type="submit" name="txt_Login" value="Login">
                                    </div>
<!--                                    <div class="signup-link">
                                        Not a member? <a href="signup.jsp">Signup now</a></div>-->
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>


        </div>
    </header>


    <script>
        const loginText = document.querySelector(".title-text .login");
        const loginForm = document.querySelector("form.login");
        const loginBtn = document.querySelector("label.login");
        const signupBtn = document.querySelector("label.signup");
        const signupLink = document.querySelector("form .signup-link a");
        signupBtn.onclick = (() => {
            loginForm.style.marginLeft = "-50%";
            loginText.style.marginLeft = "-50%";
        });
        loginBtn.onclick = (() => {
            loginForm.style.marginLeft = "0%";
            loginText.style.marginLeft = "0%";
        });
            // signupLink.onclick = (() => {
            //     signupBtn.click();
            //     return false;
            // });
    </script>


    <footer>
        <h1> </h1>
    </footer>

</body>

</html>