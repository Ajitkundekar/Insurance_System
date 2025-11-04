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
 * @author ajit
 */
@WebServlet(name = "dynamic_car_", urlPatterns = {"/dynamic_car_"})
public class dynamic_car_ extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        PrintWriter out = resp.getWriter();



        String txt_PolicyId = req.getParameter("txt_PolicyId");
        String txt_Policy_Name = req.getParameter("txt_Policy_Name");
        String txt_Cname = req.getParameter("txt_Cname");
        String car_brand = req.getParameter("car_brand");
        String model_year = req.getParameter("model_year");
        String txt_Price = req.getParameter("txt_Price");
         String use_fule = req.getParameter("use_fule");

        String event = req.getParameter("btn");
        out.println(txt_Policy_Name);
        out.println(txt_Cname);
        out.println(car_brand);
         out.println(use_fule);
        out.println(model_year);
        out.println(txt_Price);

        out.println(event);



        HttpSession session = req.getSession();

        if (event.equals("Buy")) {

            session.setAttribute("txt_PolicyId", txt_PolicyId);
            session.setAttribute("txt_Policy_Name", txt_Policy_Name);
            session.setAttribute("txt_Cname", txt_Cname);
            session.setAttribute("use_fule", use_fule);
                        session.setAttribute("txt_PolicyId", txt_PolicyId);

            session.setAttribute("cc", model_year);
            session.setAttribute("txt_Price", txt_Price);
            resp.sendRedirect("V_Profile.jsp");
            
        }



    }
}
