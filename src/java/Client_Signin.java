/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.mail.Session;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author ajit
 */
@WebServlet(name = "Client_Signin", urlPatterns = {"/Client_Signin"})
public class Client_Signin extends HttpServlet {

    private String username;
    private String password;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        

        PrintWriter out = resp.getWriter();




        String Email = req.getParameter("txt_Email");
        String Password = req.getParameter("txt_Password");
        String event = req.getParameter("txt_Login");


        out.println(Email);
        out.println(Password);
        out.println(event);

        Connection cn = null;
        Statement st = null;
        HttpSession session = req.getSession();

        if (event.equals("Login")) {
            try {
                Class.forName("com.mysql.jdbc.Driver");
                cn = (com.mysql.jdbc.Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                st = cn.createStatement();
                String sql = "select * from client_signup where txt_Email='" + Email + "' and txt_password='" + Password + "'";
                ResultSet rs = st.executeQuery(sql);
                if (rs.next()) {
                      session.setAttribute("txt_Id", rs.getString("txt_Id"));
                      session.setAttribute("txt_Name", rs.getString("txt_Name"));
                      session.setAttribute("txt_Email", rs.getString("txt_Email"));
                    
                      session.setAttribute("Email", rs.getString("txt_Id"));

//                    resp.sendRedirect("home_page.jsp");
                    resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('SignUp Sussessfully');");
                    out.println("location='home_page.jsp';");
                    out.println("</script>");
                } else {
                    out.println("Login Failed");
                    resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
//                    out.println("alert('Login Failed');");
                    out.println("alert(' Please Enter Valid Email And Password');");
                    out.println("location='signin.jsp';");
                    out.println("</script>");
                }

            } catch (Exception ex) {
                out.println(ex.toString());
            }


        }


    }
}
