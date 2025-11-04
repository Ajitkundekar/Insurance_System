<%-- 
    Document   : CAR_Policys_list
    Created on : Mar 12, 2023, 8:09:39 AM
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
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css">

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

        <!-- Template Stylesheet -->
        <link href="css/style.css" rel="stylesheet">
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
            .viewmain{
                margin-top: 15px;

                margin-right: 20px;
                margin-left: 20px;
                align-items: center;


            }
            .mains{
                margin-top: 50px;
                padding-top: 95px;
                align-items: center;
            }
            .card-img-top {

                outline: none;
                border-top-left-radius: 1px;
                border-top-right-radius: 1px;

                alignment-adjust: central;
                border: 1px solid black;

                box-shadow: 5px 5px 5px rgb(12, 12, 12);

            }
            card {
                position: relative;
                display: flex;
                flex-direction: column;
                word-wrap: break-word;
                background-color: #ecdfc3cf;
                background-clip: border-box;
                border: 2px solid black;
                border-radius: 2px ;
                align-items: center;
                outline: none;



            }
           .tablemid{
                text-align: center;
               
                padding: 20px;
                border-radius: 20px;
            }

        </style>
    </head>

    <body>
         <header>
         <%@include  file="header_admin.jsp" %>
         <div class="mains">
             <form action="new_list_car.jsp" method="POST">
                <div class="row">
                    <div class="col-8">
                        <h2 style="margin-left: 20px"> Car Policy's </h2>
                    </div>
                    <div class="col-3">
                        <div class="input-group">
  <div class="form-outline">
    <input type="search" id="form1"  name="fullname"  class="form-control" />
  </div>
                        <button type="submit"  name="btn" class="btn btn-primary">
    <i class="fas fa-search"></i>
  </button>
</div>
                        
                    </div>
                </div>
                </form>


            
                <form action="Updated_car_policy.jsp" method="POST">


               
                 
                <div class="tablemid">
                    <div class="table-responsive">

                        <table class="table table-light table-border">
                            <thead  class="table-dark">
                            <tr>
                                <th >NO</th>
                                <th> Policy Name </th>
                                <th >Image</th>
                                <th>category</th>
                                <th >Car Brand</th>
                                <th >Model Year</th>
                                <th >Fule</th>
                                <th >Price</th>
                                <th >Discription</th>
                                <th ></th>
                                <th ></th>


                            </tr>
                        </thead>

                                <%
                                Connection cn = null;
                                Statement st = null;

                                int counter = 1;
                                   String sql="";
           String name=request.getParameter("fullname");
           String event=request.getParameter("btn");
           
           if(event!=null)
           {
           sql="select * from add_vechicle_policy where txt_Policy_Name"+ "='"+name+"' ";
           }
          
           else
           {
           sql="select * from add_vechicle_policy ";
           }
                                try {

                                    Class.forName("com.mysql.jdbc.Driver");


                                    cn = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                                    st = cn.createStatement();
                                  
                                    ResultSet rs = st.executeQuery(sql);
                                    while (rs.next()) {
                            %>
                            <tbody>
                                <td> <%=counter++%></td>
 <input type="hidden" name="txt_PolicyId" value="<%=rs.getString("txt_PolicyId")%>" >

                            <td><%=rs.getString("txt_Policy_Name")%></td>
                            <input type="hidden" name="txt_Policy_Name" value="<%=rs.getString("txt_Policy_Name")%>" >

                            <td><%=rs.getString("txt_Policy_Image")%></td>
                            <input type="hidden" name="txt_Policy_Image" value="<%=rs.getString("txt_Policy_Image")%>" >

                            <td><%=rs.getString("txt_Cname")%></td>
                            <input type="hidden" name="txt_Cname" value="<%=rs.getString("txt_Cname")%>" >
                            <td><%=rs.getString("car_brand")%></td>
                            <input type="hidden" name="car_brand" value="<%=rs.getString("car_brand")%>" >

                            <td><%=rs.getString("model_year")%></td>
                            <input type="hidden" name="model_year" value="<%=rs.getString("model_year")%>" >

                            <td><%=rs.getString("use_fule")%></td>
                            <input type="hidden" name="use_fule" value="<%=rs.getString("use_fule")%>" >


                            <td><%=rs.getString("txt_Price")%></td>
                            <input type="hidden" name="txt_Price" value="<%=rs.getString("txt_Price")%>">

                            <td><%=rs.getString("txt_description")%></td>
                            <input type="hidden" name="txt_description"   value="<%=rs.getString("txt_description")%>" >








                            <td scope="col"><a href="#" class="btn btn-primary"><input type="submit" class="btn btn-primary" name="Update" value="Update"></a>

                            </td>
                            <td scope="col">     <a href="#" class="btn btn-primary"><input type="submit" class="btn btn-primary" name="Delete" value="Delete"></a>
                            </td>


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


            </form>

            </div>
        </header>

 




    <footer style="float: bottom">
        <h1> </h1>
    </footer>

</body>

</html>