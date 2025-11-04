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
@WebServlet(name = "add_health_Policy", urlPatterns = {"/add_health_Policy"})
public class add_health_Policy extends HttpServlet {

    private String P_illness;
    private String s;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        PrintWriter out = resp.getWriter();


        String P_Id = req.getParameter("txt_PolicyId");
        String P_Name = req.getParameter("txt_Policy_Name");
        String coverprice = req.getParameter("coverprice");



        String P_Category[] = req.getParameterValues("txt_Cname");
        String P_Image = req.getParameter("txt_Policy_Image");
        String P_Time = req.getParameter("txt_Timeperiod");



        String P_Price = req.getParameter("txt_Price");
        String P_Desc = req.getParameter("txt_description");

        String P_event2 = req.getParameter("btn1");
        String a = "";
        String b = "";
      

        out.println(P_Id);
        out.println(P_Name);
         out.println(a);
          for (int j= 0; j < P_Category.length; j++) {
            b += P_Category[j] + " ,";

        }
        out.println(b);
        out.println(P_Image);
        out.println(P_Time);
          out.println(coverprice);
       
       
        
        out.println(P_Price);
        out.println(P_Desc);
        out.println(P_event2);
        



        DatabaseConnection db = new DatabaseConnection();
        out.println(db.ConnectDB());
        if (P_event2.equals("Save")) {
            String query1;
            query1 = "insert into add_health_policy(txt_PolicyId,txt_Policy_Name,txt_Cname,txt_Policy_Image,txt_Timeperiod,coverprice,txt_Price,txt_description)values('" + P_Id + "','" + P_Name + "','" + b + "','img/" + P_Image + "','" + P_Time + "','" + coverprice + "','" + P_Price + "','" + P_Desc + "')";
            String result = db.Query(query1, "Record Inserted");
            out.println(result);
            resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Policy Added Sussessfully');");
                    out.println("location='list_health_policy.jsp';");
                    out.println("</script>");

        }


        if (P_event2.equals("Update")) {

            String Update = db.Update("update add_health_policy set txt_Policy_Name='" + P_Name.toString() + "',txt_Cname='" + b.toString() + "',txt_Policy_Image='img/" + P_Image.toString() + "',txt_Timeperiod='" + P_Time.toString() + "',coverprice='" + coverprice.toString() + "',txt_Price='" + P_Price.toString() + "',txt_description='" + P_Desc.toString() + "' where txt_PolicyId='" + P_Id.toString() + "'");
            out.println(Update);
            resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Policy Update Sussessfully');");
                    out.println("location='list_health_policy.jsp';");
                    out.println("</script>");

        }


        if (P_event2.equals("Delete")) {
            String delete = db.Delete("delete from add_health_policy where txt_PolicyId='" + P_Id.toString() + "'");
            out.println(delete);
            resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Policy Deleted Sussessfully');");
                    out.println("location='list_health_policy.jsp';");
                    out.println("</script>");
        }




    }
}
