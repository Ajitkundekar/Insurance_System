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
@WebServlet(name = "dynamic_health_page", urlPatterns = {"/dynamic_health_page"})
public class dynamic_health_page extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {


        PrintWriter out = resp.getWriter();



        String txt_id = req.getParameter("txt_id");

        String txt_Policy_Name = req.getParameter("txt_Policy_Name");
        String coverprice = req.getParameter("coverprice");
        String buyprice = req.getParameter("txt_Price");
        String event = req.getParameter("btn");
//       
//         String event = req.getParameter("btn");
////        out.println(txt_Name);
////        out.println(txt_Cname);
////        out.println(txt_Timeperiod);
////        out.println(illness);
//        out.println(event); 



        HttpSession session = req.getSession();

        if (event.equals("Buy")) {
            session.setAttribute("id", txt_id);
            session.setAttribute("txt_Policy_Name", txt_Policy_Name);
            session.setAttribute("coverprice", coverprice);
            session.setAttribute("buyprice", buyprice);
            resp.sendRedirect("Health_Profile_Details.jsp");
        }


    }
}
