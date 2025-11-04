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
@WebServlet(name = "view_health_buy_policy", urlPatterns = {"/view_health_buy_policy"})
public class view_health_buy_policy extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       
           
          PrintWriter out = resp.getWriter();
            HttpSession session = req.getSession();
            
        String id = req.getParameter("id");
        String p_id = req.getParameter("p_id");
       
         String event = req.getParameter("btn");
        out.println(id);
        out.println(p_id);
        out.println(event); 
            if (event.equals("print")) {
           
                      session.setAttribute("print_id", id);
                      session.setAttribute("print_P_id", p_id);
                    resp.sendRedirect("print_health_policy.jsp");
                } 
      
    }

}
