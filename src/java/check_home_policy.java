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
@WebServlet(name = "check_home_policy", urlPatterns = {"/check_home_policy"})
public class check_home_policy extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {





        PrintWriter out = resp.getWriter();




        String property_type = req.getParameter("property_type");
        String property_cover = req.getParameter("property_cover");
        String build_value = req.getParameter("build_value");
       
        String event = req.getParameter("btn1");
        out.println(property_type);
        out.println(property_cover);
        out.println(build_value);
      

        out.println(event);




        HttpSession session = req.getSession();

        if (event.equals("Check")) {

            session.setAttribute("property_type", property_type);
            session.setAttribute("property_cover", property_cover);
            session.setAttribute("build_value", build_value);
          

            resp.sendRedirect("dynamic_home_page.jsp");
        }


    }
}