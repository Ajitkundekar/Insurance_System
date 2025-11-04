<%-- 
    Document   : view_Home_buy_policy
    Created on : May 2, 2023, 7:36:23 AM
    Author     : ajit
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Home</title>
       
    <!-- Favicon -->
    <link href="img/favicon.ico" rel="icon">

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" >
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
        <script src="validation.js"></script>
        <style>
            * {
                margin: 0;
                padding: 0;
/*                color: black;*/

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
            .mains{
                margin-top: 50px;
                padding-top: 95px;
                   
            }
        </style>
    </head>

    <body  style="  color: black;">
        <header>
 
            <%@include  file="clientlogin_header.jsp" %>

            <div class="mains">
        <h3>  My Home Policy's</h3>
        <div>

            <div class="table-responsive">
                
                        <table class="table table-light table-border">
                            <thead  class="table-dark" style="  color: white !important;">
                    
                        <tr>
                            <th >Sr No.</th>
                            <th>Holder Id</th>
                            <th> Holder Name</th>                            
                            <th >Policy Name </th>
                            <th >Policy Category</th>  
                              <th >Cover Type</th>
                            <th >Home Price</th>
                            <th >Nominee Name </th>
                          
                            <th >Policy Price</th>                            
                            <th >Start Date</th>
                            <th >End Date</th>
                            
                              <th > </th>
                              <!--<th > </th>-->
                              
                       

                        </tr>
                    </thead>

                    <%
                        Connection cn = null;
                        Statement st = null;
                        int counter = 1;

                        try {

                            Class.forName("com.mysql.jdbc.Driver");


                            cn = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                            st = cn.createStatement();
                          String sql = "select * from buy_home_policy where p_id ='" + session.getAttribute("txt_Id") + "' ";

                            ResultSet rs = st.executeQuery(sql);
                            while (rs.next()) {
                    %>
                    <tbody>
                        <form method="POST" action="view_Home_buy_policy">
                    
                    <input type="hidden" name="id" value="<%=rs.getString("id")%>"> 
                    <input type="hidden"  name="p_id" value="<%=rs.getString("p_id")%>">
                    
                    
                    
                     <td> <%=counter++%></td>
                    <td><%=rs.getString("p_id")%></td>
                    <td><%=rs.getString("holder_name")%></td>
                    
                    <td><%=rs.getString("p_name")%></td>
                    <td><%=rs.getString("category")%></td>
                      <td><%=rs.getString("cover_type")%></td>

                    <td><%=rs.getString("approx_home_price")%></td>
                    <td><%=rs.getString("nominee")%></td>
                    <td><%=rs.getString("p_price")%></td>
                    <td><%=rs.getString("start_date")%></td>
                    <td><%=rs.getString("end_date")%></td>
                   
                    
                    <td scope="col"><a href="#"  class="btn btn-primary"><input type="submit" class="btn btn-primary" name="btn" value="print"></a>
                    <!--</td>-->
                    <!--<td scope="col"><a id="myButton" href="sigin.jsp" class="btn btn-primary"  class="disabled">Renew</a>-->

                    </td>
                     </form>


                    <script>
       const button = document.getElementById("myButton");

// Parse the start date retrieved from the JSP code
const startDate = new Date("<%=rs.getString("start_date")%>");

// Calculate one year from the start date
const oneYearFromStart = new Date(startDate);
oneYearFromStart.setFullYear(startDate.getFullYear() + 1);

// Get today's date
const today = new Date();

if (today >= oneYearFromStart) {
  button.classList.remove("disabled"); // enable the button if one year has passed
}

                    </script>
                    </tbody>
                    <%
                            }
                        } catch (Exception ex) {
                            out.println(ex.toString());
                        }


                    %>
                </table>
               
            </div>



        </div>


</div>


    </header>


    <footer>
        <h1> </h1>
    </footer>

</body>

</html>