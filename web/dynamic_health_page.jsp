<%-- 
    Document   : dynamic_health_page
    Created on : Apr 7, 2023, 7:43:25 AM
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
        </style>
    </head>

    <body style="color: black ">
        <%@include  file="clientlogin_header.jsp" %>
        <header>
            <br>  <br>  <br>  <br>  <br>  <br>  <br>
            


                <div class="row">
                    <div class="col-8">
                        <h2 style="margin-left: 20px"> Health Policy's </h2>
                    </div>
                    <div class="col-3">
                        
                        </div>

                    </div>
              
         


           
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
                            sql = "select * from add_health_policy where txt_Timeperiod='" + session.getAttribute("Timeperiod") + "' AND coverprice='" + session.getAttribute("Price") + "'";

                            ResultSet rs = st.executeQuery(sql);
                            while (rs.next()) {

                    %>




                    <script>
                        function cal()
                        { 
               
                            var a= <%=rs.getString("txt_Price")%>;
                            var b=<%=session.getAttribute("anc")%>;
                            var d= a+b;
               
                            document.getElementById("tprice").value=a+b;
                        }
              
               
                  
            
                    </script>

                    <div class="card mb-3" style="max-width: 800px; border: 2px solid black;box-shadow: inset 3px 2px 2px 2px  gzray;margin-left: 20px">
                        <form action="dynamic_health_page" method="POST">
                            <div class="row g-0">
                                <div class="col-md-4">
                                    <h5 class="card-title">  <%=counter++%></h5>
                                    <img src="<%=rs.getString("txt_Policy_Image")%>"style=" height: 80% " class="card-img-top img-fluid rounded-start" alt="image not found">
                                    <input type="hidden" name="txt_Policy_Image" value="<%=rs.getString("txt_Policy_Image")%>" >
                                    <input type="hidden" name="txt_id" value="<%=rs.getString("txt_PolicyId")%>" >

                                </div>
                                <div class="col-md-8">
                                    <div class="card-body" style="width: auto">

                                        <h5 class="card-title"> Policy Name:-<%=rs.getString("txt_Policy_Name")%></h5>
                                        <input type="hidden" name="txt_Policy_Name" value="<%=rs.getString("txt_Policy_Name")%>" >


                                        <h5 class="card-title"> Policy For:-<%=rs.getString("txt_Cname")%></h5>

                                        <h5 class="card-title"> insure age :- less than <%=rs.getString("txt_Timeperiod")%></h5>
                                        <h5 class="card-title">  Cover Amount:-<%=rs.getString("coverprice")%></h5>
                                        <input type="hidden" name="coverprice" value="<%=rs.getString("coverprice")%>" >

                                        <p class="card-text desc"  overflow-y: "scroll">Description:-<%=rs.getString("txt_description")%></p>
<!--                                        <p class="card-text"  style="display: inline-block"> Price:- <input type="text" id="tprice" onclick="cal()"></p>-->

                                        <p class="card-text"  style="display: inline-block"> Price:-<%=rs.getString("txt_Price")%></p>
                                        <input type="hidden" name="txt_Price" value="<%=rs.getString("txt_Price")%>" >

                                        <a href="#" class="btn btn-primary"><input type="submit" class="btn btn-primary" name="btn" value="Buy"></a>



                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>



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

    </body>

</html>