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
@WebServlet(name = "Health_Document", urlPatterns = {"/Health_Document"})
public class Health_Document extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       
        
        
            
      PrintWriter out = resp.getWriter();
       
       
        HttpSession session = req.getSession();
        String images1= req.getParameter("images");
         String txt_Document_Name1 = req.getParameter("txt_Document_Name1");
           String txt_document1= req.getParameter("txt_document1");
           
           
            String txt_Document2= req.getParameter("txt_Document2");
             String txt_Sign= req.getParameter("txt_Sign");
                String btn= req.getParameter("btn1");
                
        
                         out.println(images1);
                    out.println(txt_Document_Name1);
                   out.println(txt_document1);
                
                     out.println(txt_Document2);
                      out.println(txt_Sign);
                       out.println(btn); 
                       
                       
          
       DatabaseConnection db=new DatabaseConnection();
        out.println(db.ConnectDB());
        
            if (btn.equals("Next")) {
//            String query1;
//            query1 = "insert into health_document(D_id,pimage,txt_Document_Name1,txt_document1,txt_Document2,txt_Sign)values "
//                    + "('" + session.getAttribute("txt_Id") + "','" + images1 + "','"+ txt_Document_Name1 + "','" + txt_document1 + "','"+txt_Document2+"','" + txt_Sign + "')";
//            String result = db.Query(query1, "Record Inserted");
//            out.println(result);
//            
             session.setAttribute("images1", images1);
            session.setAttribute("txt_Document_Name1", txt_Document_Name1);
            session.setAttribute("txt_document1", txt_document1);
            session.setAttribute("txt_Document2", txt_Document2);
           session.setAttribute("txt_Sign", txt_Sign);
                       resp.sendRedirect("Health_Nominiee.jsp");


        }
        
    }

    
    
    
}
