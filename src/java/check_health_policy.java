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
@WebServlet(name = "check_health_policy", urlPatterns = {"/check_health_policy"})
public class check_health_policy extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {





        PrintWriter out = resp.getWriter();




        String txt_Name = req.getParameter("txt_Name");
        String txt_Cname = req.getParameter("txt_Cname");
        String txt_Timeperiod = req.getParameter("txt_Timeperiod");
        String txt_Price = req.getParameter("txt_Price");

        String illness = req.getParameter("illness");
         String abc = req.getParameter("abc");

        String event = req.getParameter("btn1");
        out.println(txt_Name);
        out.println(txt_Cname);
        out.println(txt_Timeperiod);
        out.println(illness);
         out.println(abc);
        out.println(event);



        Connection cn = null;
        Statement st = null;
        HttpSession session = req.getSession();

        if (event.equals("Check")) {

            session.setAttribute("txt_Name", txt_Name);
            session.setAttribute("txt_Cname", txt_Cname);
            session.setAttribute("Timeperiod", txt_Timeperiod);
            session.setAttribute("illness", illness);
            session.setAttribute("Price", txt_Price);
                        session.setAttribute("anc", abc);

            resp.sendRedirect("dynamic_health_page.jsp");
        }


    }
}