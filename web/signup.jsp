<%-- Document : signup 
Created on : Feb 20, 2023, 9:28:55 AM 
Author : ajit 
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>

<html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Signup </title>
        <link rel="stylesheet"
              href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js">
        </script>
        <script src="validation.js"></script>
        <script src="style.css"></script>
        <style>
            * {
                margin: 0;
                padding: 0;

            }









            ::selection {
                background: #0286eb;
                color: #fff;
            }
            .wrapper {
                overflow: hidden;
                /* max-width: 390px; */
                width: 600px;
/*                height: 600px;*/

                background: #FF4E50;
  background: #ADA996;  /* fallback for old browsers */
background: -webkit-linear-gradient(to right, #EAEAEA, #DBDBDB, #F2F2F2, #ADA996);  /* Chrome 10-25, Safari 5.1-6 */
background: linear-gradient(to right, #EAEAEA, #DBDBDB, #F2F2F2, #ADA996); /* W3C, IE 10+/ Edge, Firefox 16+, Chrome 26+, Opera 12+, Safari 7+ */

   
                padding: 2%;
                margin-left: 200px;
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
                height: 70%;
                width: 90%;
                outline: none;
                padding-left: 15px;
                border-radius: 5px;
                border: 1px solid rgb(218, 208, 228);
                border-bottom-width: 2px;
                border-right-width: 3px;
                font-size: 15px;
                transition: all 0.3s ease;
            }

            .form-inner form .field input[type="password"] {
                height: 70%;
                width: 90%;
                outline: none;
                padding-left: 15px;
                border-radius: 5px;
                border: 1px solid lightgrey;
                border-bottom-width: 2px;
                border-right-width: 3px;
                font-size: 17px;
                transition: all 0.3s ease;
                margin-left: 20px;
            }

            .form-inner form .textaread {
                height: 150%;
                width: 90%;
                outline: none;
                padding-left: 15px;
                border-radius: 5px;
                border: 1px solid lightgrey;
                border-bottom-width: 2px;
                border-right-width: 3px;
                font-size: 17px;
                transition: all 0.3s ease;
            }

            .form-inner form .field .gender {
                display: inline-block;
                height: 33%;
                width: 10%;
                outline: none;
                padding-left: 15px;
                margin-left: 50px;
                border-radius: 5px;
                border: 1px solid lightgrey;
                border-bottom-width: 2px;
                border-right-width: 3px;
                font-size: 17px;
                transition: all 0.3s ease;
                
            }

            .form-inner form .field input:focus {
                border-color: #38383a;
                box-shadow: inset 0 1px 4px #000000;
            }
            .form-inner form .textaread:focus {
                border-color: #38383a;
                box-shadow: inset 0 1px 4px #000000;
            }

            .form-inner form .field input::placeholder {
                color: #decece;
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
                /* height: 50px; */
                width: 50%;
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
                width: 50%;
                z-index: 2;
                position: relative;
                background: none;
                /* background: -webkit-linear-gradient(right, #f31212, #ef1010, #210a0a, #f90b0b); */
                border: none;
                color: #fff;
                padding-left: 0;
                border-radius: 5px;
                font-size: 20px;
                font-weight: 500;
                cursor: pointer;
            }

            .password_confirm_button {

                /* font-family: 'BALLO BHAI', cursive; */
                margin: 10px 9px;
                /* background: #000; */
                /* color: rgb(243, 243, 243); */
                /* background: rgb(208, 150, 150); */
                align-content: flex-end;
                padding: 2px 10px;
                border: 3px solid gray;
                border-radius: 14px;
                text-decoration: none;
                margin: 0px 2px 2px 10px;
                align-items: center;

                cursor: pointer;


            }

            .password_confirm_button {


                margin: 10px 9px;

                align-content: flex-end;
                padding: 2px 10px;
                border: 3px solid gray;
                border-radius: 14px;
                text-decoration: none;
                margin: 10px 2px 2px 10px;
                align-items: center;

                cursor: pointer;


            }

            ul.valid-password {
                margin-top: 8px;
                font-size: 14px;
                line-height: 24px;
                list-style: circle;
            }

            li.valid {
                color: green;
                list-style: disc;
            }
        </style>


        <script type="text/javascript">
            window.onload=function(){
                var today = new Date().toISOString().split('T')[0];
                //     document.getElementsByName("txt_DOBa")[0].setAttribute('min', today);
                document.getElementsByName("DOB")[0].setAttribute('max', today);
            }

        </script>


    </head>

    <body autocomplete=" off">

        <%      Connection cn = null;
            Statement st = null;
            String id = "1";
            String id1 = "1";
            try {
                Class.forName("com.mysql.jdbc.Driver");
                cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                st = cn.createStatement();
                String sql = "select * from client_signup";
                ResultSet rs = st.executeQuery(sql);
                while (rs.next()) {
                    id = String.valueOf(Integer.parseInt(rs.getString("txt_Id")) + 1);
                }

            } catch (Exception ex) {
                out.println(ex);
            }%> 
        <header>


            <div class="container">
                <div style="padding-left:10px">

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
                                    Sign Up </div>

                            </div>
                            <div class="form-container">

                                <div class="form-inner">
                                    <form action="signup" method="POST" autocomplete="off"  class="login">
                                        <div class="row">
                                            <div class="col-3">
                                                <div class="field">
                                                    <span>ID:</span>
                                                    <input type="text" placeholder="ID" value="<%=id%>" name="txt_Id"
                                                           onkeypress="javascript:return isNumber(event)"
                                                           maxlength="10" disabled="">
                                                </div>
                                            </div>


                                            <div class="col-6">

                                                <div class="field">
                                                    <span> Name: </span>
                                                    <input type="text" name="txt_Name"
                                                           placeholder="Enter Your Full Name"
                                                           onkeypress="javascript:return isString(event)">
                                                </div>
                                            </div>
                                            <div class="col-3">

                                                <div class="field">

                                                    <span> DOB:</span>
                                                    <input type="date" name="DOB" id="">



                                                </div>



                                            </div>
                                            <div class="col-6">
                                                <div class="field">
                                                    <span>Email:</span>
                                                    <input type="email" name="txt_Email"
                                                           placeholder="Enter Your Email Address">
                                                </div>

                                            </div>

                                            <div class="col-6">
                                                <div class="field">
                                                    <span>Gender:</span> <br>

                                                    <input class="gender" type="radio" name="txt_Gender"
                                                           value="male"> Male
                                                    <input class="gender" type="radio" name="txt_Gender"
                                                           value="female"> Female

                                                </div>

                                            </div>

                                            <div class="col-6">

                                                <div class="field">
                                                    <span>Address:</span>
                                                    <textarea name="txt_Address" id="" cols="33" rows="8"
                                                              class="textaread"
                                                              ></textarea>

                                                </div>
                                            </div>
                                            <div class="col-6">
                                                <div class="field">
                                                    <span>Username:</span>
                                                    <input type="text" name="txt_UserName"
                                                           placeholder="Enter UserName"

                                                           maxlength="15">
                                                </div>
                                            </div>
                                            <div class="row">
                                                <div class="col-6"></div>
                                                <div class="col-6">

                                                    <div class="field">

                                                        <span> Password: </span>
                                                        <input type="password" placeholder="Password"name="txt_password" id="txt_pass"
                                                               maxlength="12"  pattern=".{8,}" minlength="8"   required>

                                                    </div>



                                                </div>
                                            </div>

                                            <div class="row">

                                                <div class="col-6">


                                                    <div class="field">


                                                        <span>Confirm Password</span>
                                                        <input type="password" name="Key" placeholder="Confirm Password" 
                                                               maxlength="12"  pattern=".{8,}" minlength="8" id="txt_cpass" required>
                                                    </div>





                                                </div>
                                                <div class="col-3">
                                                    <div class="field">
                                                        <br>

                                                        <button type="submit" class="password_confirm_button" id="btn2">Confirm</button>

                                                    </div>
                                                </div>




                                            </div>
                                            



                                        </div>
<br>




                                        <div class="row">
                                            <div class="col-4"></div>
                                            <div class="col-4">
                                                <div class="field btn">
                                                    <div class="btn-layer">
                                                    </div>
                                                    <input type="submit" name="Clogin"id="btn" value="Signup">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="signup-link">
                                            Have an account? <a href="signin.jsp">Signin now</a></div>
                                    </form>


                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </header>



        <footer>
            <h1> </h1>
        </footer>

        <script type="text/javascript">
            $(function () {
                $("#btn2").click(function () {
                    var password = $("#txt_pass").val();
                    var confirmPassword = $("#txt_cpass").val();
                    if (password != confirmPassword) {
                        alert("Passwords do not match.");
                        return false;
                    }
                    return true;
                });
            });
        </script>


    </body>

</html>