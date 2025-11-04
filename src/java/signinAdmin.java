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
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author ajit
 */
@WebServlet(name = "signinAdmin", urlPatterns = {"/signinAdmin"})
public class signinAdmin extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out = resp.getWriter();




        String Email = req.getParameter("txt_Email");
        String Password = req.getParameter("txt_Password");
        String key1 = req.getParameter("txt_Key");

        String event = req.getParameter("txt_Login");


        out.println(Email);
        out.println(Password);
        out.println(key1);
        out.println(event);
        
        Connection cn = null;
        Statement st = null;



        if (event.equals("Login")) {
            try {
                Class.forName("com.mysql.jdbc.Driver");
                cn = (com.mysql.jdbc.Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                st = cn.createStatement();
                String sql = "select * from adminsignup where txt_Emaila='" + Email + "' and txt_passworda='" + Password + "' and Key1='" + key1 + "'";
                ResultSet rs = st.executeQuery(sql);
                if (rs.next()) {

//                    resp.sendRedirect("admin_home.jsp");
                       
            resp.setContentType("text/html;charset=UTF-8");
      out.println("<script type=\"text/javascript\">");
      out.println("alert('Login successfully');");
      out.println("location='admin_home.jsp';");
      out.println("</script>");
                } else {
                    out.println("Login Failed");
                     resp.setContentType("text/html;charset=UTF-8");
      out.println("<script type=\"text/javascript\">");
      out.println("alert('Login Failed!!! Please Enter Valid Email And Password');");
      out.println("location='signin.jsp';");
      out.println("</script>");
                }

            } catch (Exception ex) {
                out.println(ex.toString());
            }


        }


    }
}
