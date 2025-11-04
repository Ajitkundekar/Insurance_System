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
import javax.servlet.http.HttpSession;

/**
 *
 * @author ajit
 */
@WebServlet(name = "V_Nominiee", urlPatterns = {"/V_Nominiee"})
public class V_Nominiee extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
          PrintWriter out = resp.getWriter();
          
              HttpSession session = req.getSession();
           String txt_Nominee_Name= req.getParameter("txt_Nominee_Name");
            String txt_Relation_With_Nominee= req.getParameter("txt_Relation_With_Nominee");
             String txt_Dob= req.getParameter("txt_Dob");
                String txt_Age= req.getParameter("txt_Age");
                   
                   
                   
                       String btn= req.getParameter("btn1");
              
                   
                   
         
             
                    out.println(txt_Nominee_Name);
                   out.println(txt_Relation_With_Nominee);
                    out.println(txt_Dob);
                     out.println(txt_Age);
                      out.println(btn);
                      
                      
                      
          
       DatabaseConnection db=new DatabaseConnection();
        out.println(db.ConnectDB());
        
        
           if (btn.equals("Save")) {
//            String query1;
//            query1 = "insert into vechicle_nominee(nom_id,txt_Nominee_Name,txt_Relation_With_Nominee,txt_Dob,txt_Age)values('" + session.getAttribute("txt_Id") + "','"+ txt_Nominee_Name + "','" + txt_Relation_With_Nominee + "','" + txt_Dob + "','" + txt_Age + "')";
//            String result = db.Query(query1, "Record Inserted");
//            out.println(result);
            
            session.setAttribute("txt_Nominee_Name", txt_Nominee_Name);
            session.setAttribute("txt_Relation_With_Nominee", txt_Relation_With_Nominee);
            session.setAttribute("txt_Dob", txt_Dob);
            session.setAttribute("txt_Age", txt_Age);
                                    resp.sendRedirect("v_payment.jsp");

            
//              String query4;
//            query4 = "insert into vechicle_nominee(nom_id,txt_Nominee_Name,txt_Relation_With_Nominee,txt_Dob,txt_Age)values('" + session.getAttribute("txt_Id") + "','" + session.getAttribute("txt_Nominee_Name") + "','" + session.getAttribute("txt_Relation_With_Nominee") + "','" + session.getAttribute("txt_Dob") + "','" + session.getAttribute("txt_Age") + "')";
//            String result4 = db.Query(query4, "Record Inserted");
//            out.println(result4);

        }
                     
    }

     
}
