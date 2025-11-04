<%-- 
    Document   : print_home_Policy
    Created on : May 2, 2023, 10:03:27 AM
    Author     : ajit
--%>

<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Connection"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <title>Insurance System</title>
        <meta content="width=device-width, initial-scale=1.0" name="viewport">
        <meta content="Free HTML Templates" name="keywords">
        <meta content="Free HTML Templates" name="description">

        <!-- Favicon -->
        <link href="img/favicon.ico" rel="icon">

        <!-- Google Web Fonts -->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" >
        <link
            href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&family=Rubik:wght@400;500;600;700&display=swap"
            rel="stylesheet">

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
        <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.0/css/bootstrap.min.css" crossorigin="anonymous">
        <link rel="stylesheet" href="pdf.css" />
        <script src="pdf.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.9.2/html2pdf.bundle.js"></script>


        <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.3.1/jspdf.umd.min.js"></script>
        <script>
            function downloadPDF() {
                const pdf = new jsPDF();
                const elementToPrint = document.getElementById('jsp'); // replace with your JSP page element ID
                pdf.addHTML(elementToPrint, function() {
                    pdf.save('jsp-page.pdf');
                });
            }
        </script>

    </head>
    <style>
        * {
            padding: 10px;

        }

        .nav {
            align-items: center;
            padding-left:15%;
        }
        .sizes{
            height: 40px; 

        }
        .declaration{

        }

    </style>


    <body  id="jsp">
        <!-- Spinner Start -->
        <!-- <div id="spinner" class="show bg-white position-fixed translate-middle w-100 vh-100 top-50 start-50 d-flex align-items-center justify-content-center">
            <div class="spinner"></div>
        </div> -->
        <!-- Spinner End -->





        <div id="jsp-page">

            <div class=" nav" id="invoice">

                <div id="invoice">
                    <img src="img/icon/icon-02-primary.png" alt="" />

                    <h1 class="">
                        <i>Rajvardhan Insurance Services</i>
                    </h1>

                </div>



            </div>
            <!-- Navbar & Carousel End -->

            <div class="mains">
                <div class="row">

                    <%
                        Connection cn = null;
                        Statement st = null;

                        String sql = "";


                        try {

                            Class.forName("com.mysql.jdbc.Driver");


                            cn = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                            st = cn.createStatement();

                            sql = "select * from buy_home_policy where id='" + session.getAttribute("print_id") + "' AND p_id='" + session.getAttribute("print_P_id") + "'";

                            ResultSet rs = st.executeQuery(sql);
                            while (rs.next()) {
                    %>
                    <hr>
                    <div class="col-12">
                        <h3> Policy details</h3>
                    </div>


                    <div class="col-6 sizes">
                        <h5>Policy Name:<%=rs.getString("p_name")%></h5>
                    </div>

                    <div class="col-6 sizes"> <h5>Policy Price: <%=rs.getString("p_price")%></h5></div>
                    <div class="col-6 sizes">
                        <h5>Cover Home/Building Price: <%=rs.getString("approx_home_price")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Cover type:<%=rs.getString("cover_type")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Category:<%=rs.getString("category")%></h5>
                    </div>
                    <div class="col-6 sizes">

                    </div>
                    <div class="col-6 sizes">
                        <h5>Start Date:<%=rs.getString("start_date")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>End Date:<%=rs.getString("end_date")%></h5>
                    </div>
                    <%
                            }
                        } catch (Exception ex) {
                            out.println(ex.toString());
                        }


                    %>

                    <%



                        try {

                            Class.forName("com.mysql.jdbc.Driver");


                            cn = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                            st = cn.createStatement();

                            sql = "select * from home_profile_details where id='" + session.getAttribute("print_id") + "' AND profile_id='" + session.getAttribute("print_P_id") + "'";

                            ResultSet rs = st.executeQuery(sql);
                            while (rs.next()) {
                    %>
                    <hr>
                    <div class="col-12">
                        <h3> Holder Details</h3>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Profile Id: <%=rs.getString("profile_id")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Name:<%=rs.getString("txt_Full_Name")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Aadhar No:<%=rs.getString("txt_Aadhaar")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>PAN No:<%=rs.getString("txt_Pan")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>DOB:<%=rs.getString("txt_Date")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Gender:<%=rs.getString("txt_Gender")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Maritial Status:<%=rs.getString("txt_Maritial")%></h5>
                    </div>
                    <div class="col-12">
                        <h5>Address:<%=rs.getString("txt_Address")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>occupation:<%=rs.getString("txt_Occupation")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Email:<%=rs.getString("txt_Email")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Mobile No:<%=rs.getString("txtMobile1")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Alternate Mobile No:<%=rs.getString("txt_Mobile2")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Taluka:<%=rs.getString("txt_Taluka")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>State:<%=rs.getString("txt_State")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Country:<%=rs.getString("txt_Country")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>PIN Code:<%=rs.getString("txt_PIN_Code")%></h5>
                    </div>
                    <%
                            }
                        } catch (Exception ex) {
                            out.println(ex.toString());
                        }


                    %>

                    <%



                        try {

                            Class.forName("com.mysql.jdbc.Driver");


                            cn = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                            st = cn.createStatement();

                            sql = "select * from home_property_details where pro_id='" + session.getAttribute("print_id") + "' AND id='" + session.getAttribute("print_P_id") + "'";

                            ResultSet rs = st.executeQuery(sql);
                            while (rs.next()) {
                    %>
                    <div class="col-12">

                    </div>
                    <div class="col-12">

                    </div>
                    <hr>

                    <div class="col-12">
                        <div class="col-12">

                        </div>
                        <div class="col-12">

                        </div>
                        <h3> Property Details</h3>
                    </div>
                    <div class="col-6 sizes">
                        <h5>House No.:<%=rs.getString("txt_House_No")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Block No.:<%=rs.getString("txt_Block_No")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Building/House Name:<%=rs.getString("txt_Building_Name")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Address:<%=rs.getString("txt_Street")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>City:<%=rs.getString("txt_city")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>District:<%=rs.getString("txt_district")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>State:<%=rs.getString("txt_state")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>PIN Code:<%=rs.getString("txt_Pin")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Country:<%=rs.getString("txt_country")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>solw Owner:<%=rs.getString("sole_owner")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Co-applicant Name :<%=rs.getString("txt_Co_applicant_Name")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Co-applicant DOB:<%=rs.getString("txt_Co_applicant_dob")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Building Under construction:<%=rs.getString("under_construction")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Year Of Construction:<%=rs.getString("txt_y_OF_Costruction")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Completed Date:<%=rs.getString("txt_comp_date")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Construction Type:<%=rs.getString("txt_Construction_details")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Building Area:<%=rs.getString("txt_area")%></h5>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Building Current Value:<%=rs.getString("txt_value")%></h5>
                        <br>
                    </div>
                    <%
                            }
                        } catch (Exception ex) {
                            out.println(ex.toString());
                        }


                    %>

                    <%



                        try {

                            Class.forName("com.mysql.jdbc.Driver");


                            cn = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                            st = cn.createStatement();

                            sql = "select * from home_document where id='" + session.getAttribute("print_id") + "' AND D_id='" + session.getAttribute("print_P_id") + "'";

                            ResultSet rs = st.executeQuery(sql);
                            while (rs.next()) {
                    %>

                    <hr>
                    <div class="col-12">
                        <h3> Document</h3>
                    </div>
                    <div class="col-6 sizes">
                        <h5>First Document name:<%=rs.getString("txt_Document_Name1")%></h5>

                    </div>
                    <div class="col-6 sizes">
                        <h5>second Document Name :<%=rs.getString("txt_Document_Name2")%></h5>

                    </div>
                    <%
                            }
                        } catch (Exception ex) {
                            out.println(ex.toString());
                        }


                    %>

                    <%



                        try {

                            Class.forName("com.mysql.jdbc.Driver");


                            cn = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                            st = cn.createStatement();

                            sql = "select * from home_nominee where id='" + session.getAttribute("print_id") + "' AND nom_id='" + session.getAttribute("print_P_id") + "'";

                            ResultSet rs = st.executeQuery(sql);
                            while (rs.next()) {
                    %>
                    <hr>

                    <div class="col-12">
                        <h3> Nominee Details</h3>
                    </div>
                    <div class="col-6 sizes">
                        <h5>Nominee Name :<%=rs.getString("txt_Nominee_Name")%></h5>

                    </div>
                    <div class="col-6 sizes">
                        <h5>Relation with Holder:<%=rs.getString("txt_Relation_With_Nominee")%></h5>

                    </div>
                    <div class="col-6 sizes">
                        <h5>Nominee DOB:<%=rs.getString("txt_Dob")%></h5>

                    </div>
                    <div class="col-6 sizes">
                        <h5>Nominee Age:<%=rs.getString("txt_Age")%></h5>

                    </div>  <%
                            }
                        } catch (Exception ex) {
                            out.println(ex.toString());
                        }


                    %>


                    <div class="col-12 declaration">
                        <br>
                        <br><br><br><br><br><br><br><br><br><br><br><br>


                        <h3> Decleration</h3>
                    </div>

                    <div class="col-12">
                        I/We hereby declare that the statements made by me/ us in this proposal form are true to the best of my/our knowledge and belief and I/We hereby agree that this declaration shall form the basis of the contract between me/ us and SBI General Insurance Company Limited.

                        If any additions or alterations are carried out in the risk proposed after the submission of this proposal form then the same should be conveyed to the Insurers immediately. <br>

                        Date: <br>

                        Place: <br>

                        Insurance is subject matter of solicitation. For more detailed risk factors, terms & conditions, <br>

                        please read sales brochure carefully, before concluding a sale.
                        <br>
                        <div class="row">


                            <%



                                try {

                                    Class.forName("com.mysql.jdbc.Driver");


                                    cn = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                                    st = cn.createStatement();

                                    sql = "select * from home_profile_details where id='" + session.getAttribute("print_id") + "' AND profile_id='" + session.getAttribute("print_P_id") + "'";

                                    ResultSet rs = st.executeQuery(sql);
                                    while (rs.next()) {
                            %>

                            <div class="col-6"> <br><br><br><br><%=rs.getString("txt_Full_Name")%> <br>Proposer's Signature:<br> </div>

                            <div class="col-6"><br><br><br> <br><br>Signature of the Witness <br> </div>
                                <%
                                        }
                                    } catch (Exception ex) {
                                        out.println(ex.toString());
                                    }


                                %>
                        </div>



                    </div>





                </div>



            </div>
        </div>           
       <a href="#" download="download.html" >Download</a>
<br />
<br />
<%--<button   onclick="downloadAll(window.links)">DOWNLOAD</button>--%>
    </body>

</html>