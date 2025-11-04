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
@WebServlet(name = "add_vechicle_Policy", urlPatterns = {"/add_vechicle_Policy"})
public class add_vechicle_Policy extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        PrintWriter out = resp.getWriter();




        String P_Id = req.getParameter("txt_PolicyId");
        String P_Name = req.getParameter("txt_Policy_Name");


        String P_Category = req.getParameter("txt_Cname");
        String P_Image = req.getParameter("txt_Policy_Image");
        String p_brand = req.getParameter("car_brand");
        String Fuel_Use = req.getParameter("Fuel_Use");
        String year = req.getParameter("model_year");
        String P_Price = req.getParameter("txt_Price");
        String P_Desc = req.getParameter("txt_description");

        String P_event2 = req.getParameter("btn1");


        out.println(P_Id);
        out.println(P_Name);
        out.println(P_Category);
        out.println(P_Image);
        out.println(p_brand);
        out.println(Fuel_Use);
        out.println(year);
        out.println(P_Price);
        out.println(P_Desc);
        out.println(P_event2);



        DatabaseConnection db = new DatabaseConnection();
        out.println(db.ConnectDB());
        if (P_event2.equals("Save")) {
            String query1;
            query1 = "insert into add_vechicle_policy(txt_PolicyId,txt_Policy_Name,txt_Cname,txt_Policy_Image,car_brand,use_fule,model_year,txt_Price,txt_description)values('" + P_Id + "','" + P_Name + "','" + P_Category + "','img/" + P_Image + "','" + p_brand + "','" + Fuel_Use + "','" + year + "','" + P_Price + "','" + P_Desc + "')";
            String result = db.Query(query1, "Record Inserted");
            out.println(result);
             resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Policy Added Sussessfully');");
                    out.println("location='new_list_car.jsp';");
                    out.println("</script>");

        }


        if (P_event2.equals("Update")) {

            String update = db.Update("update add_vechicle_policy set txt_Policy_Name='" + P_Name.toString() + "',txt_Cname='" + P_Category.toString() + "',txt_Policy_Image='img/" + P_Image.toString() + "',car_brand='" + p_brand.toString() + "',use_fule='" + Fuel_Use.toString() + "',model_year='" + year.toString() + "',txt_Price='" + P_Price.toString() + "',txt_description='" + P_Desc.toString() + "' where txt_PolicyId='" + P_Id.toString() + "' ");
            out.println(update);
             resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Policy Update Sussessfully');");
                    out.println("location='new_list_car.jsp';");
                    out.println("</script>");

        }


        if (P_event2.equals("Delete")) {
            String delete = db.Delete("delete from add_vechicle_policy where txt_PolicyId='" + P_Id.toString() + "'");
            out.println(delete);
             resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Policy Deleted Sussessfully');");
                    out.println("location='new_list_car.jsp';");
                    out.println("</script>");
        }




    }
}
