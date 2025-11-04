/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;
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
@WebServlet(name = "dynamic_home_", urlPatterns = {"/dynamic_home_"})
public class dynamic_home_ extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

    
        PrintWriter out = resp.getWriter();




        String txt_Policy_Name = req.getParameter("txt_Policy_Name");
        String insure = req.getParameter("insure");
        String txt_Price = req.getParameter("txt_Price");
       
         String event = req.getParameter("btn");
        out.println(txt_Policy_Name);
        out.println(insure);
        out.println(txt_Price);
        out.println(event); 
       
        

        HttpSession session = req.getSession();

        if (event.equals("Buy")) {
           
                      session.setAttribute("txt_Policy_Name", txt_Policy_Name);
                      session.setAttribute("insure", insure);
                      session.setAttribute("txt_Price",txt_Price);   
                    resp.sendRedirect("Home_Profile_Details.jsp");
                } 
    
    
    
    }
    
}
