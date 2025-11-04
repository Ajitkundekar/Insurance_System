<%-- 
    Document   : view_health_buy_policy
    Created on : May 2, 2023, 7:36:53 AM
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
        <h3>  My Health Policys</h3>
         
        <div>

            <div class="table-responsive">

                        <table class="table table-light table-border">
                            <thead  class="table-dark" style="  color: white !important;">
                    
                        <tr>
                            <th >Sr No.</th>
                            <th>Holder Id</th>
                            <th> Holder Name</th>
                              <th >Policy Name </th>
                            <th >Insured Person </th>
                            <th >Relation with Holder</th>  
                              <th >Cover Price </th>
                               
                           
                            <th >Policy Price</th> 
                            <th >Nominee </th>
                            <th >Start Date</th>
                            <th >End Date</th>
                            
                              <th > </th>
                              
                       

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
                            String sql = "select * from health_payment where p_id ='" + session.getAttribute("txt_Id") + "' ";
                            ResultSet rs = st.executeQuery(sql);
                            while (rs.next()) {
                    %>
                    <tbody>
                 
                        <form method="POST" action="view_health_buy_policy">
                    
                    <input type="hidden" name="id" value="<%=rs.getString("id")%>"> 
                    <input type="hidden"  name="p_id" value="<%=rs.getString("p_id")%>">
                    

                     

                     <td> <%=counter++%></td>
                    <td><%=rs.getString("p_id")%></td>
                    <td><%=rs.getString("holder_name")%></td>
                    <input  type="hidden" name="f1" value="<%=rs.getString("id")%>">
                    <input  type="hidden" name="f2" value="<%=rs.getString("p_id")%>">
                    <td><%=rs.getString("p_name")%></td>
                    <td><%=rs.getString("insured_person")%></td>
                      <td><%=rs.getString("relation")%></td>

                    <td><%=rs.getString("coverprice")%></td>
                    <td><%=rs.getString("price")%></td>
                    <td><%=rs.getString("nommine_name")%></td>
                    <td><%=rs.getString("startdate")%></td>
                    <td><%=rs.getString("end_date")%></td>
                    <td scope="col"><a href="#" class="btn btn-primary"><input type="submit" class="btn btn-primary" name="btn" value="print"></a>
                    </td>

                     </form>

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