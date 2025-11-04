<%-- Document : Home_Property_Details Created on : Feb 25, 2023, 7:49:19 AM Author : ajit --%>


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
     document.getElementsByName("txt_Co_applicant_dob")[0].setAttribute('max', today);
    }

      </script>
      <script type="text/javascript">
     window.onload=function(){
     var today = new Date().toISOString().split('T')[0];
     document.getElementsByName("txt_comp_date")[0].setAttribute('min', today);
//     document.getElementsByName("txt_comp_date")[0].setAttribute('max', today);
    }

      </script>
    </head>

    <body style=" color: black">
        <header>
            <%@include  file="clientlogin_header.jsp" %>


            <div style="padding-left:16px; padding-top: 130px">
                <div class="data_nav">

                    <ul class="nav justify-content-center">

                        <li class="nav-item">
                            <a class="nav-link " href="Home_Profile_Details.jsp">Policy Holder Details</a>
                        </li>



                        <li class="nav-item">
                            <a class="nav-link active" href="Home_Property_Details.jsp">Property Details</a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link" href="Home_Document_Details.jsp">Document Upload</a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link" href="Home_Nominiee.jsp">

                                Nominee</a>
                        </li>


                    </ul>
                </div>
                <!-- main coding -->
                <div class="mains">
                    <form class="row g-3" action="Home_Property_Details" method="POST">
                        <div class="col-md-3">
                            <label for="" class="form-label"> House No:</label>
                            <input type="text" class="form-control" name="txt_House_No" required placeholder="Enter  House Number"
                                   onkeypress="javascript:return isAlphanumric(event)" maxlength="30">
                            
                        </div>
                        <div class="col-md-3">
                            <label for="" class="form-label"> Block No:</label>
                            <input type="text" name="txt_Block_No" class="form-control" id=""
                                   onkeypress="javascript:return isAlphanumric(event)" maxlength="10" required="" placeholder="Enter Block Number">
                        </div>
                        <div class="col-4">
                            <label for="" class="form-label">Home/Building Name:</label>
                            <input type="text" class="form-control" name="txt_Building_Name" id="" placeholder="Home/Building Name"
                                   onkeypress="javascript:return isString(event)" maxlength="30">
                        </div>
                        <!-- <div class="col-3"> </div> -->
                        <div class="col-7">
                            <label for="" class="form-label">Street :</label>
                            <input type="text" class="form-control" name="txt_Street" id="" placeholder="Street"
                                   onkeypress="javascript:return isAlphanumric(event)" maxlength="55" required="">
                        </div>




                        <div class="col-3">
                            <label for="" class="form-label"> City:</label>
                            <input type="text" name="txt_city" class="form-control" id="" placeholder="City"
                                   onkeypress="javascript:return isString(event)" required="">
                        </div>
                        <div class="col-3">
                            <label for="" class="form-label"> District:</label>
                            <input type="text" class="form-control" name="txt_district" id="" placeholder=" District"
                                   onkeypress="javascript:return isString(event)" required="">

                        </div>
                        <div class="col-3">
                            <label for="" class="form-label"> State :</label>
                            <input type="text" class="form-control" name="txt_state" id="" placeholder=" State"
                                   onkeypress="javascript:return isString(event)" required="">

                        </div>

                        <div class="col-3">
                            <label for="" class="form-label">PIN Code:</label>
                            <input type="text" name="txt_Pin" class="form-control" id="" placeholder="PIN Code "
                                   onkeypress="javascript:return isNumber(event)" required="">

                        </div>
                        <div class="col-3">
                            <label for="" class="form-label"> country:</label>
                            <input type="text" class="form-control" name="txt_country" id="" placeholder=" Country " required="">
                        </div>

                        <div class="col-md-3">
                        </div>

                        <div class="col-md-12">
                            <hr>
                            Are you the sole owner of the property?



                            <input type="radio" id=" owner" name="sole_owner" value="Yes" onclick="RadioButton()">
                            <label for="age1">Yes</label>
                            <input type="radio" id="ownerno" name="sole_owner" value="No" onclick="RadioButton()">
                            <label for="age1">No</label>



                        </div>


                        <div class="col-4">
                            <hr>
                            If You are not the sole owner ,please provide following details
                        </div>

                        <div class="col-4">
                            <hr>
                            <label for="" class="form-label"> Name Of The Co_applicant:</label>
                            <input type="text" name="txt_Co_applicant_Name" class="form-control" id="Co_applicant_Name"
                                   placeholder="Enter Name Of The Co_applicant" 
                                   onkeypress="javascript:return isString(event)">
                        </div>
                        <div class="col-3">
                            <hr>

                            <label for="" class="form-label"> Age Of The Co_applicant:</label>
                            <input type="text" name="txt_Co_applicant_dob" class="form-control" id="Co_applicant_dob" maxlength="3" onkeypress="javascript:return isNumber(event)"  >

                        </div>



                        <div class="col-4">
                            <hr>
                            <br>
                            the building under construction?



                            <input type="radio" id="under_construction" name="under_construction" value="Yes" onclick="Button()" >
                            <label for="age1">Yes</label>
                            <input type="radio" id="under_constructionno" name="under_construction" value="No" onclick="Button3() ">
                            <label for="age1">No</label>



                        </div>
                        <div class="col-4">
                            <hr>
                            <label for="" class="form-label"> If alrady costructed then,Enter year of construction?</label>
                            <input type="text" class="form-control" name="txt_y_OF_Costruction" id="com_year" placeholder="Year
                                   "  onkeypress="javascript:return isNumber(event)" maxlength="4">
                        </div>

                        <div class="col-4">
                            <hr>
                            <br>

                            <label for="" class="form-label"> if Yes provide expected date of completion</label>
                            <input type="date" name="txt_comp_date" class="form-control" id="expected_date" >
                        </div>




                        <div class="col-md-3">
                            <br>
                            <label for="" class="form-label"> Construction Detail:</label>
                            <select id="Fule" name="txt_Construction_details" class="form-select">
                                <option hidden="">--select--</option>
                                <option> RCC(Reinforced Cement Concrete)</option>
                                <option> PCC(Plain Cement Concrete )</option>
<!--                                <option> ...</option>-->

                            </select>
                        </div>
                        <div class="col-3"><br>
                            <label for="" class="form-label"> Total Area Of Property: </label>
                            
                               <div class="form-inline">
                            <div class="input-group">
<!--                                <div class="input-group-prepend"><span class="input-group-text"></span></div>-->
                                <input type="text" class="form-control text-right" name="txt_area"id="exampleInputAmount"  placeholder="39.25" onkeypress="javascript:return isFloat(event)" required>
                                <div class="input-group-append"><span class="input-group-text">.sq ft</span></div>
                            </div>
                        </div>
                        </div>
                        <div class="col-3"><br>
                            <label for="" class="form-label"> Market Value of Property: </label>
                            <div class="form-inline">
                            <div class="input-group">
<!--                                <div class="input-group-prepend"><span class="input-group-text"></span></div>-->
                                <input type="text" class="form-control text-right"  name="txt_value"id="exampleInputAmount"  onkeypress="javascript:return isFloat(event)" required>
                                <div class="input-group-append"><span class="input-group-text">Rs</span></div>
                            </div>
                        </div>
                        </div>


                        <div class="col-12">
                            <br>
                        </div>




                        <div class="col-3">
                            <!--<button type="submit" name="btn" value="BACK" onclick="myFunction()"class="btn btn-primary">back</button>-->
                      <a  onclick="history.back()"  value="Back"class="btn btn-primary" href="Home_Profile_Details.jsp" role="button">Back</a>

                        </div>
                        <div class="col-6">

                        </div>
                        <div class="col-3">
                            <button type="submit" name="btn1"  value="Save"class="btn btn-primary">Save And Next</button>

                   




                </div>

 </form>

            </div>
            <footer>
                <h1> </h1>
            </footer>



        </div>
    </header>











   
    <script>
        function RadioButton() {
    if (document.getElementById(' owner').checked) {

        document.getElementById('Co_applicant_Name').disabled = true;
         document.getElementById('Co_applicant_dob').disabled = true;
    }
    else{
        
        document.getElementById('Co_applicant_Name').disabled = false;
         document.getElementById('Co_applicant_dob').disabled = false;
    }
}
    </script>
     <script>
        function Button() {
    if (document.getElementById('under_construction').checked) {

        document.getElementById('com_year').disabled = true;
         document.getElementById('expected_date').disabled = false;
    }
     
}
    </script>
     <script>
        function Button3() {
   
      if (document.getElementById('under_constructionno').checked) {
        
        document.getElementById('com_year').disabled = false;
         document.getElementById('expected_date').disabled = true;
    }
}
    </script>

</body>

</html>