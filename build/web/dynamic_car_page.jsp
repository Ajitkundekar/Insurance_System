<%-- 
    Document   : dynamic_car_page
    Created on : Apr 7, 2023, 7:42:29 AM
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
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js">






        </script>
        <script src="validation.js"></script>
        <style>
            * {
                margin: 0;
                padding: 0;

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
                margin-top: 15px;
                margin: 8px;
                margin-left: 50px

            }
            
            .card-img-top {
    border-top-left-radius: 1px;
    border-top-right-radius: 1px;
    height: 273px;
}
card {
    position: relative;
    display: flex;
    flex-direction: column;
    min-width: 0;
    word-wrap: break-word;
    background-color: #ecdfc3cf;
    background-clip: border-box;
    border: 1px solid rgba(0,0,0,0.125);
    border-radius: 2px;
    align-items: center;
}
     .card-img-top {
                width: 80%; 
                outline: none;
                border-top-left-radius: 1px;
                border-top-right-radius: 1px;
                height: 273px;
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
            .mainhead{
               
            }
        </style>
    </head>

    <body>
        <div class="container-fluid">

            <%@include  file="clientlogin_header.jsp" %>
        </div>
        <div class="mainhead">
            <header><br>  <br>  <br>  <br>  <br>  <br>  <br>


                <h3> Car Policy's </h3>
                <div>
                    <div class="row">
                        
                            <%
                        Connection cn = null;
                        Statement st = null;

                        int counter = 1;
                        String sql = "";



                        try {

                            Class.forName("com.mysql.jdbc.Driver");


                            cn = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                            st = cn.createStatement();
                            sql = "select * from add_vechicle_policy where car_brand='" + session.getAttribute("car_price") + "' AND txt_Cname='" + session.getAttribute("txt_Cname") + "'AND model_year='" + session.getAttribute("carcc") + "'";

                            ResultSet rs = st.executeQuery(sql);
                            while (rs.next()) {
          
                    %>
                              
                        
                          


                        <div class="col-sm-3 viewmain"style="width: 360px;">
                            
                            <form action="dynamic_car_" method="POST">
                                <div class="card " style="width: 365px; margin: 30px;   align-items: center; border: 2px solid black; box-shadow: 10px 10px 3px  gray;">
                                    <h5 class="card-title">  <%=counter++%></h5>
                                    <img src="<%=rs.getString("txt_Policy_Image")%>" class="card-img-top" alt="image not found">
                                      <input type="hidden" name="txt_PolicyId" value="<%=rs.getString("txt_PolicyId")%>" >
                                    <input type="hidden" name="txt_Policy_Name" value="<%=rs.getString("txt_Policy_Name")%>" >
                                    <input type="hidden" name="txt_Cname" value="<%=rs.getString("txt_Cname")%>" >
                                    <input type="hidden" name="aprox_price" value="<%=rs.getString("car_brand")%>" >
                                    <input type="hidden" name="model_year" value="<%=rs.getString("model_year")%>" >
                                      <input type="hidden" name="txt_Price" value="<%=rs.getString("txt_Price")%>" >
                                      <input type="hidden" name="use_fule" value="<%=rs.getString("use_fule")%>" >


                                    <div class="card-body">
                                        <h5 class="card-title"> Policy Name:-<%=rs.getString("txt_Policy_Name")%></h5>
                                        <h5 class="card-title"> Category Name:-<%=rs.getString("txt_Cname")%></h5>
                                        <h5 class="card-title"> car Price Aprox-<%=rs.getString("car_brand")%></h5>
                                        <h5 class="card-title">  Engine CC:-<%=rs.getString("model_year")%></h5>
                                        <h5 class="card-title"> Use Fuel:-<%=rs.getString("use_fule")%></h5>
                                        <p class="card-text desc"  overflow-y: "scroll"><%=rs.getString("txt_description")%></p>
                                        <p class="card-text"> Price:-<%=rs.getString("txt_Price")%></p>

                                        <a href="#" class="btn btn-primary"><input type="submit" class="btn btn-primary" name="btn" value="Buy"></a>

                                    </div>
                                </div>
                            </form>
                        </div>

                        <!--                                        <div class="col-sm-1"></div>-->

                        <%
                                }
                            } catch (Exception ex) {
                                out.println(ex.toString());
                            }


                        %>
                    </div>

                </div>



            </header>


            <footer>
                <h1> </h1>
            </footer>
        </div>
    </body>

</html>