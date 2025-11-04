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
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author ajit
 */
public class Forgot_password extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        /*
         * To change this template, choose Tools | Templates
         * and open the template in the editor.
         */


        PrintWriter out = resp.getWriter();

        String Email = req.getParameter("txt_Email");
        String password = req.getParameter("txt_Password");


        String Save = req.getParameter("btn_save");




        out.println(Email);
        out.println(password);

        out.println(Save);

        DatabaseConnection db = new DatabaseConnection();
        out.println(db.ConnectDB());

        Connection cn = null;
        Statement st = null;

        if (Save.equals("Save")) {

            try {

                Class.forName("com.mysql.jdbc.Driver");
                cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
                st = cn.createStatement();
                String sql = "select * from adminsignup where txt_Emaila='" + Email + "'";
                ResultSet rs = st.executeQuery(sql);
                if (rs.next()) {

                    String query1 = "update adminsignup set txt_passworda='" + password + "' where txt_Emaila='" + Email + "'";
                    String result = db.Query(query1, "Record Updated");
                    out.println(result);

                    resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Update Password Sussessfully');");
                    out.println("location='signin.jsp';");
                    out.println("</script>");
                } else {
                    resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Incorrect Password ');");
                    out.println("location='signin.jsp';");
                    out.println("</script>");
                }



            } catch (Exception ex) {
                out.println(ex.toString());
            }
        }

    }
}
