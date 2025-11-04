/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author ajit
 */
@WebServlet(name = "Adminsignup", urlPatterns = {"/Adminsignup"})
public class Adminsignup extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out = resp.getWriter();

        String Ida = req.getParameter("txt_Ida");
        String FullNamea = req.getParameter("txt_Namea");
        String DOBa = req.getParameter("txt_DOBa");
        String Emaila = req.getParameter("txt_Emaila");
        String Gendera = req.getParameter("txt_Gendera");
        String Addressa = req.getParameter("txt_Addressa");
        String UserNamea = req.getParameter("txt_UserNamea");
        String Passa = req.getParameter("txt_passworda");

        String Keys = req.getParameter("Key");
        String eventa = req.getParameter("Alogin");

        out.println(Ida);
        out.println(FullNamea);
        out.println(DOBa);
        out.println(Emaila);
        out.println(Gendera);
        out.println(Addressa);
        out.println(UserNamea);
        out.println(Passa);
        out.println(Keys);
        out.println(eventa);


        DatabaseConnection db = new DatabaseConnection();
        out.println(db.ConnectDB());
        if (eventa.equals("Signup")) {
            String query1;
            query1 = "insert into adminsignup(txt_Namea,txt_DOBa,txt_Emaila,txt_Gendera,txt_Addressa,txt_UserNamea,txt_passworda,Key1)values('" + FullNamea + "','" + DOBa + "','" + Emaila + "','" + Gendera + "','" + Addressa + "','" + UserNamea + "','" + Passa + "','" + Keys + "')";
            String result = db.Query(query1, "Record Inserted");
            out.println(result);
                 resp.setContentType("text/html;charset=UTF-8");
      out.println("<script type=\"text/javascript\">");
      out.println("alert('Signup successfully');");
      out.println("location='admin_login.jsp';");
      out.println("</script>");


        }







    }
}
