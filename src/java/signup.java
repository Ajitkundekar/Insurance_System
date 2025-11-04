/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.security.ProtectionDomain;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author ajit
 */
@WebServlet(name = "signup", urlPatterns = {"/signup"})
public class signup extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out = resp.getWriter();

        String Id = req.getParameter("txt_Id");
        String FullName = req.getParameter("txt_Name");
        String DOB = req.getParameter("DOB");
        String Email = req.getParameter("txt_Email");
        String Gender = req.getParameter("txt_Gender");
        String Address = req.getParameter("txt_Address");
        String UserName = req.getParameter("txt_UserName");
        String Pass = req.getParameter("txt_password");

//        String Key = req.getParameter("Key");
        String event = req.getParameter("Clogin");


        out.println(Id);
        out.println(FullName);
        out.println(DOB);
        out.println(Email);
        out.println(Gender);
        out.println(Address);
        out.println(UserName);
        out.println(Pass);

//                out.println(Key);
        out.println(event);
        DatabaseConnection db = new DatabaseConnection();
        out.println(db.ConnectDB());
        if (event.equals("Signup")) {
            String query1;
            query1 = "insert into client_signup(txt_Name,txt_DOB,txt_Email,txt_Gender,txt_Address,txt_UserName,txt_password)values('" + FullName + "','" + DOB + "','" + Email + "','" + Gender + "','" + Address + "','" + UserName + "','" + Pass + "')";
            String result = db.Query(query1, "Record Inserted");
            out.println(result);
            
            resp.setContentType("text/html;charset=UTF-8");
      out.println("<script type=\"text/javascript\">");
      out.println("alert('Signup successfully');");
      out.println("location='signin.jsp';");
      out.println("</script>");

        }


    }
}
