<%-- 
    Document   : V_Nominiee
    Created on : Feb 24, 2023, 8:39:20 PM
    Author     : ajit
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Home</title>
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
                    /*width: 100%;*/
                    margin: 0;
                    padding: 14px;
                    border: none;
                }

                .topnav .btn {
                    border: 1px solid rgb(29, 24, 24);

                }
            }

            .drop_menu {
                margin-top: 10px;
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

            .dropdown-toggle ul {
                margin-top: 10;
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

        </style>
         <script type="text/javascript">
     window.onload=function(){
     var today = new Date().toISOString().split('T')[0];
//     document.getElementsByName("txt_DOBa")[0].setAttribute('min', today);
     document.getElementsByName("txt_Dob")[0].setAttribute('max', today);
    }

      </script>
    </head>

    <body style="color: black">
        <header>
            <%@include  file="clientlogin_header.jsp" %>


        <div style="padding-left:16px; padding-top: 130px">
            <div class="data_nav">

                <ul class="nav justify-content-center">

                    <li class="nav-item">
                        <a class="nav-link " href="V_Profile.jsp">Policy Holder Details</a>
                    </li>


                    <li class="nav-item">
                        <a class="nav-link " href="Vechicle.jsp">Vechical Details</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="V_Document.jsp">Document Upload</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link active" href="V_Nominiee.jsp">

                            Nominee</a>
                    </li>

                </ul>
            </div>
            <!-- main coding -->
            <div class="mains">
                <form action="V_Nominiee" method="POST">
                    <div class="row">
                        <div class="col-6">
                            <label for="" class="form-label">Nominee Name :</label>
                            <input type="text" name="txt_Nominee_Name" class="form-control" id="" placeholder="Enter Nominee Name"
                                   onkeypress="javascript:return isString(event)" maxlength="40">
                        </div>

                        <div class="col-4">
                            <label for="" class="form-label">Relation With Nominee :</label>
                            <input type="text" name="txt_Relation_With_Nominee" class="form-control" id="" placeholder="Relation"
                                   onkeypress="javascript:return isString(event)" maxlength="25">
                        </div>
                        <div class="col-2">

                        </div>
                        <div class="col-3">
                            <label for="" class="form-label">Date Of Birth :</label>
                            <input type="date" name="txt_Dob"class="form-control" id="DOB" oninput="ageCalculator()" placeholder=" ">
                        </div>
                        <div class="col-2">
                            <label for="" class="form-label">Age:</label>
                            <input type="text"  name="txt_Age"class="form-control" id="result" placeholder=" "
                                   onkeypress="javascript:return isNumber(event)">

                            <br>
                        </div>

                        <div class="col-7"></div>
                        <br>

                        <div class="col-3">
                            <!--<button type="submit" onclick="history.back()"  class="btn btn-primary">Back</button>-->
                            <a  onclick="history.back()" value="Back"class="btn  btn-primary" href="V_Document.jsp" role="button">Back</a>

                        </div>
                        <div class="col-6">

                        </div>
                        <div class="col-3">
                            <button type="submit" value="Save" name="btn1" class="btn btn-primary">Save And Next</button>
                        </div>




                    </div>
                </form>




            </div>



        </div>




    </div>
    <footer>
        <h1> </h1>
    </footer>
</header>
            
 <script>  
function ageCalculator() {  
    var userinput = document.getElementById("DOB").value;  
    var dob = new Date(userinput);  
     
      
    //calculate month difference from current date in time  
    var month_diff = Date.now() - dob.getTime();  
      
    //convert the calculated difference in date format  
    var age_dt = new Date(month_diff);   
      
    //extract year from date      
    var year = age_dt.getUTCFullYear();  
      
    //now calculate the age of the user  
    var age = Math.abs(year - 1970);  
      
    //display the calculated age  
    return document.getElementById("result").value =age ;  
     
}  
</script>


<!--<script>
    function myFunction() {
        window.location.href = "  ";
    }

    function myFunctions() {
        window.location.href = "";
    }
</script>-->


</body>

</html>