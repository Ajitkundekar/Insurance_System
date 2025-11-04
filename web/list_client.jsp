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
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js">






        </script>
        <script src="validation.js"></script>
        <style>
            * {
                margin: 0;
                padding: 0;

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
            .tablemid {
                margin: 5px;
                margin-left: 15px;
                border: 2px solid black;
            }
            .mains{
                margin-top: 50px;
                padding-top: 95px;

            }

        </style>
    </head>

    <body>
        <header>
            <%@include  file="header_admin.jsp" %>

            <div class="mains">


                <h3>  All Register Client </h3>


                <div class="tablemid">
                    <div class="table-responsive">

                        <table class="table table-light table-border">
                            <thead  class="table-dark">

                                <tr>
                                    <th >Id</th>
                                    <th>Full Name </th>
                                    <th >user Name</th>
                                    <th>Email</th>
                                    <th >DOB</th>
                                    <th >Gender</th>
                                    <th >Address</th>
                                    <!--<th ></th>-->

                                </tr>
                            </thead>

                            <%
                                Connection cn = null;
                                Statement st = null;


                                try {

                                    Class.forName("com.mysql.jdbc.Driver");


                                    cn = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                                    st = cn.createStatement();
                                    String sql = "select * from client_signup";
                                    ResultSet rs = st.executeQuery(sql);
                                    while (rs.next()) {
                            %>




                            <td><%=rs.getString("txt_Id")%></td>
                            <td><%=rs.getString("txt_Name")%></td>
                            <td><%=rs.getString("txt_UserName")%></td>
                            <td><%=rs.getString("txt_Email")%></td>
                            <td><%=rs.getString("txt_DOB")%></td>
                            <td><%=rs.getString("txt_Gender")%></td>
                            <td><%=rs.getString("txt_Address")%></td>
                            <!--                            <td scope="col"><a href="#" class="btn btn-primary"><input type="submit" class="btn btn-primary" name="btn_next" value="Remove"></a>
                                                        </td>-->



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