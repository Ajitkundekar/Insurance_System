<%-- 
    Document   : add_health_Policy
    Created on : Mar 12, 2023, 12:35:52 PM
    Author     : ajit
--%>

<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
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

            @media screen and (max-width: 1000px) {

                .topnav a,
                .topnav .btn {
                    float: none;
                    display: block;
                    text-align: left;
                    /*width: 100%;*/
                    margin-left: 85px;
                    padding: 14px;
                    border: none;
                }

                .topnav .btn {
                    /*border: 1px solid rgb(29, 24, 24);*/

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

            .card{
                display: table-cell;

                display: table-cell;
                /* margin: 167px; */
                padding: 20px;
                /*padding-left: px;*/
                border: 2px solid black;

            }
            .card-body {



                font-weight: 700;
                width: inherit;
                padding-top: 10px;
            }
            .viewmain{
                margin-top: 5px;
                margin: 8px;
                margin-left: 50px

            }

            .navbar-toggler-icon {
                background-color: #454343;
            }

            .navbar-toggler-icon {
                background-color: #454343;
            }

            ::selection {
                background: #fa4299;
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



                padding: 30px;
                margin-left: 22vw;
                border-radius: 5px;
                box-shadow: 0 1px 20px #000000;
                border: 2px solid black;
                margin-bottom: 20px;
                margin-top: 130px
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


            input[type="checkbox"] {
                display: none;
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

            .form-inner form .field input[type="file"] {
                height: 80%;
                width: 100%;
                outline: none;
                text-align: center;
                padding-left: 15px;
                border-radius: 5px;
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

            .form-inner form .field {
                height: 50px;
                width: 98%;
                margin-top: 20px;
            }
            .form-inner form .field .gender {
                display: inline-block;
                height: 35%;
                width: 11%;
                font-weight: 900;
                outline: none;
                text-align: center;
                /*padding-left: 10px;*/
                /*margin-left: 15px;*/
                border-radius: 5px;
                border: 1px solid lightgrey;
                border-bottom-width: 2px;
                border-right-width: 3px;
                font-size: 17px;
                transition: all 0.3s ease;
            }
            checkbox{
                display:inline-table;
            }

        </style>
        <%      Connection cn = null;
            Statement st = null;
            String id = "1";
            try {
                Class.forName("com.mysql.jdbc.Driver");


                cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                st = cn.createStatement();
                String sql = "select * from add_health_policy";
                ResultSet rs = st.executeQuery(sql);
                while (rs.next()) {
                    id = String.valueOf(Integer.parseInt(rs.getString("txt_PolicyId")) + 1);
                }

            } catch (Exception ex) {
                out.println(ex);
            }%> 
    </head>

    <body>
        <header>

            <%@include  file="header_admin.jsp" %>

            <div style="padding-left:16px">


                <div class="signup jambotron">

                    <div class="wrapper jambotron">
                        <div class="title-text">
                            <div class="title login">
                                Add Health Policy</div>

                        </div>
                        <div class="form-container">

                        </div>
                        <div class="form-inner">
                            <form action="add_health_Policy" method="POST" class="login">
                                <div class="row">
                                    <div class="col-3">
                                        <div class="field">
                                            <span>Policy Id:</span>
                                            <input type="text" name="txt_PolicyId" value=" <%=request.getParameter("txt_PolicyId")%>"  placeholder="Policy Id "
                                                   onkeypress="javascript:return isNumber(event)" required>
                                        </div></div>
                                    <div class="col-9">
                                        <div class="field">
                                            <span>Policy _Name:</span>
                                            <input type="text" name="txt_Policy_Name" placeholder="Policy Name" value=" <%=request.getParameter("txt_Policy_Name")%>"
                                                   onkeypress="javascript:return isString(event)" >
                                            <br>
                                        </div></div>
                                </div>
                                <br>

                                <div class="field">
                                    <h6>
                                        <span>Policy For</span> <br>
                                    </h6>
                                    <input class="gender" type="checkbox" name="txt_Cname" value="Owner"   > Self
                                    <input class="gender" type="checkbox" name="txt_Cname" value="Spouse"  > Spouse
                                    <input class="gender" type="checkbox" name="txt_Cname"  value="Son"  > Son
                                    <input class="gender" type="checkbox" name="txt_Cname"  value="Daughter"  > Daughter
                                    <input class="gender" type="checkbox" name="txt_Cname" value="Father"  >Father
                                    <input class="gender" type="checkbox" name="txt_Cname" value="Mother"    >Mother
                                    <input class="gender" type="checkbox" name="txt_Cname" value="Grand_Father"    >Grand Father
                                    <input class="gender" type="checkbox" name="txt_Cname" value="Grand_Mother"    >Grand Mother




                                </div>
                                <br>
                                <div class="field">
                                    <h6>

                                        <label for="ID">Policy Image :</label>
                                    </h6>
                                    <input type="file" name="txt_Policy_Image" placeholder=" "value=" <%=request.getParameter("txt_Policy_Image")%>" >
                                </div>
                                <div class="field">
                                    <h6>

                                        <label>Age Of Insured Person:</label>
                                        </h5>
                                        <div>
                                            <div class=" selection">
                                                <select class="form-select form-select-lg mb-3 "
                                                        name="txt_Timeperiod" id="age" onclick="cal()" 
                                                        aria-label=".form-select-lg example">
                                                    <option  selected  > <%=request.getParameter("txt_Timeperiod")%></option>
                                                    <option value="17"> 1-17 </option>
                                                    <option value="35"> 18-35</option>
                                                    <option value="45"> 36-45</option>
                                                    <option value="50"> 46-50</option>
                                                    <option value="55"> 51-55</option>
                                                    <option value="60"> 55-60</option>
                                                    <option value="65">61-65</option>
                                                    <option value="70"> 66-70</option>
                                                    <option value="75"> 71-75</option>
                                                    <option value="80"> 76-80</option>
                                                    <option value="81"> Grater Than 80</option>

                                                </select>
                                            </div>
                                        </div>
                                </div>
                                <br>
<!--                                <div class="field">
                                    <h6>
                                        <span>Any existing illness to insured person:</span> <br>
                                    </h6>
                                    <input class="gender" type="checkbox" name="p_illness"  id="illness"
                                           value="Diabetes"> Diabetes
                                    <input class="gender" type="checkbox" name="p_illness" id="illness"
                                           value="BP"> BP / Hypertension
                                    <input class="gender" type="checkbox" name="p_illness" id="illness"
                                           value="Heart_Ailments"> Heart Ailments
                                    <input class="gender" type="checkbox" name="p_illness" id="illness"
                                           value="Surgical_procedure"> Surgical procedure
                                    <input class="gender" type="checkbox" name="p_illness" id="illness"
                                           value="OHI"> Other health issues
                                    <input class="gender" type="checkbox" name="p_illness" id="illness"
                                           value="NONE"> none of this 
                                </div>-->
                                <!--<br>-->

                                <div class="field">
                                    <h6>

                                        <label>Cover Amount:</label>
                                        </h5>
                                        <div>
                                            <div class=" selection">
                                                <select class="form-select form-select-lg mb-3 "
                                                        name="coverprice"  id="amountcover" onclick="cal()"
                                                        aria-label=".form-select-lg example">
                                                    <option  selected  ><%=request.getParameter("coverprice")%></option>
                                                    <option value="100000" >  100000</option>
                                                    <option value="200000"> 200000</option>
                                                    <option value="300000" >  300000</option>
                                                    <option value="400000">  400000</option>
                                                    <option value="500000">  500000</option>



                                                </select>
                                            </div>
                                        </div>
                                </div>
                                <div class="field">
                                    <span>policy amount:</span>
                                    <input type="text" name="txt_Price"  placeholder="Policy Amount" id="p_amount" onclick="cal()" value=" <%=request.getParameter("txt_Price")%>"
                                           onkeypress="javascript:return isNumber(event)" >
                                </div>
                                <div class="field">
                                    <span>Description:</span>
                                    <textarea name="txt_description" id="" cols="33" rows="8"
                                              class="textaread"
                                              onkeypress="javascript:return isAlphanumric(event)"><%=request.getParameter("txt_description")%></textarea>

                                </div>
                                <br><br><br>
                                <br>
                                <div class="row">
                                    <div class="col-2">


<!--                                        <div class="field btn">
                                            <div class="btn-layer">
                                            </div>
                                            <input type="submit" name="btn1" value="Save">
                                        </div>-->
                                    </div>
                                    <div class="col-4">
                                        <div class="field btn">
                                            <div class="btn-layer">
                                            </div>
                                            <input type="submit" name="btn1" value="Update">
                                        </div>
                                    </div>
                                    <div class="col-4">
                                        <div class="field btn">
                                            <div class="btn-layer">
                                            </div>
                                            <input type="submit" name="btn1" value="Delete">
                                        </div>
                                    </div>


<!--                                    <div class="col-3">
                                        <div class="field btn">
                                            <div class="btn-layer">
                                            </div>
                                            <input type="submit" name="btn1" value="Search">
                                        </div>
                                    </div>-->
                                </div>

                            </form>

                        </div>
                    </div>

                </div>

            </div>






        </header>

        <footer>
            <h1> </h1>
        </footer>

        <script>
            
            function cal()
            {
                var a=document.getElementById("age").value;
                var b=document.getElementById("amountcover").value;
//                c=document.getElementById("illness").value;
                if(a==17){
                    if(b==100000){                 
                        document.getElementById("p_amount").value=1802;
                    }
                    else if(b==200000){
                      
                        document.getElementById("p_amount").value=2689;
                    }
                    else if(b==300000){
                      
                        document.getElementById("p_amount").value=3362;
                    }
                    else if (b==400000){
                      
                        document.getElementById("p_amount").value=4168;
                    }
                    else{
                      
                        document.getElementById("p_amount").value=4572;
                        
                    }
                  
                }
                  
                
                  if(a==35){
                    if(b==100000){                 
                        document.getElementById("p_amount").value=2226;
                    }
                    else if(b==200000){
                      
                        document.getElementById("p_amount").value=3213;
                    }
                    else if(b==300000){
                      
                        document.getElementById("p_amount").value=4016;
                    }
                    else if (b==400000){
                      
                        document.getElementById("p_amount").value=4980;
                    }
                    else{
                      
                        document.getElementById("p_amount").value=6181;
                    }
                  
                }
                  if(a==45){
                    if(b==100000){                 
                        document.getElementById("p_amount").value=2865;
                    }
                    else if(b==200000){
                      
                        document.getElementById("p_amount").value=3636;
                    }
                    else if(b==300000){
                      
                        document.getElementById("p_amount").value=4545;
                    }
                    else if (b==400000){
                      
                        document.getElementById("p_amount").value=5636;
                    }
                    else{
                      
                        document.getElementById("p_amount").value=6181;
                    }
                  
                }
                  if(a==50){
                    if(b==100000){                 
                        document.getElementById("p_amount").value=4125;
                    }
                    else if(b==200000){
                      
                        document.getElementById("p_amount").value=5319;
                    }
                    else if(b==300000){
                      
                        document.getElementById("p_amount").value=6648;
                    }
                    else if (b==400000){
                      
                        document.getElementById("p_amount").value=8244;
                    }
                    else{
                      
                        document.getElementById("p_amount").value=9042;
                    }
                  
                }
                  if(a==55){
                    if(b==100000){                 
                        document.getElementById("p_amount").value=5061;
                    }
                    else if(b==200000){
                      
                        document.getElementById("p_amount").value=6725;
                    }
                    else if(b==300000){
                      
                        document.getElementById("p_amount").value=8406;
                    }
                    else if (b==400000){
                      
                        document.getElementById("p_amount").value=10423 ;
                    }
                    else{
                      
                        document.getElementById("p_amount").value=11432 ;
                    }
                  
                }
                  if(a==60){
                    if(b==100000){                 
                        document.getElementById("p_amount").value= 5749 ;
                    }
                    else if(b==200000){
                      
                        document.getElementById("p_amount").value=  8681 ;
                    }
                    else if(b==300000){
                      
                        document.getElementById("p_amount").value= 10852  ;
                    }
                    else if (b==400000){
                      
                        document.getElementById("p_amount").value=  13456;
                    }
                    else{
                      
                        document.getElementById("p_amount").value=14758;
                    }
                  
                }
                  if(a==65){
                    if(b==100000){                 
                        document.getElementById("p_amount").value=7983;
                    }
                    else if(b==200000){
                      
                        document.getElementById("p_amount").value= 12056;
                    }
                    else if(b==300000){
                      
                        document.getElementById("p_amount").value= 15070;
                    }
                    else if (b==400000){
                      
                        document.getElementById("p_amount").value= 18686;
                    }
                    else{
                      
                        document.getElementById("p_amount").value= 20495;
                    }
                  
                }
                  if(a==70){
                    if(b==100000){                 
                        document.getElementById("p_amount").value= 11016;
                       
                    }
                    else if(b==200000){
                      
                        document.getElementById("p_amount").value= 16635;
                    }
                    else if(b==300000){
                      
                        document.getElementById("p_amount").value= 20793;
                    }
                    else if (b==400000){
                      
                        document.getElementById("p_amount").value=25784 ;
                    }
                    else{
                      
                        document.getElementById("p_amount").value= 28279;
                    }
                  
                }
                  if(a==75){
                    if(b==100000){                 
                        document.getElementById("p_amount").value= 13308;
                    }
                    else if(b==200000){
                      
                        document.getElementById("p_amount").value= 20097;
                    }
                    else if(b==300000){
                      
                        document.getElementById("p_amount").value=25121 ;
                    }
                    else if (b==400000){
                      
                        document.getElementById("p_amount").value=31150;
                        
                    }
                    else{
                      
                        document.getElementById("p_amount").value= 34164;
                    }
                  
                }
                  if(a==80){
                    if(b==100000){                 
                        document.getElementById("p_amount").value=15970; 
                    }
                    else if(b==200000){
                      
                        document.getElementById("p_amount").value=24116; 
                    }
                    else if(b==300000){
                      
                        document.getElementById("p_amount").value= 30145;
                    }
                    else if (b==400000){
                      
                        document.getElementById("p_amount").value= 37368;
                    }
                    else{
                      
                        document.getElementById("p_amount").value= 40997;
                    }
                  
                }
                
                  if(a==81){
                    if(b==100000){                 
                        document.getElementById("p_amount").value= 18365;    
                    }
                    else if(b==200000){
                      
                        document.getElementById("p_amount").value= 27733;
                    }
                    else if(b==300000){
                      
                        document.getElementById("p_amount").value=34667; 
                    }
                    else if (b==400000){
                      
                        document.getElementById("p_amount").value= 42987;
                    }
                    else{
                      
                        document.getElementById("p_amount").value= 47147;
                    }
                  
                }
            }
        </script>

    </body>

</html>