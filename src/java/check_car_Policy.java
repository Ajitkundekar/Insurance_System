/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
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
@WebServlet(name = "check_car_Policy", urlPatterns = {"/check_car_Policy"})
public class check_car_Policy extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
   




        PrintWriter out = resp.getWriter();

        String rto_city = req.getParameter("rto_city");
                String rto_code = req.getParameter("rto_code");


        String txt_Cname = req.getParameter("txt_Cname");
        String car_brand = req.getParameter("car_brand");
        String Fuel_Use = req.getParameter("Fuel_Use");
                String carcc = req.getParameter("carcc");

        String Rdate = req.getParameter("Rdate");
        String txt_name = req.getParameter("txt_name");
        String mobile = req.getParameter("mobile");
        String event = req.getParameter("btn1");
        
        
        
        
        out.println(txt_Cname);
        out.println(car_brand);
        out.println(Fuel_Use);
        out.println(carcc);
        out.println(Rdate);
        out.println(rto_code);
        out.println(rto_city);
        out.println(txt_name);
        out.println(mobile);
        out.println(event);


        HttpSession session = req.getSession();

        if (event.equals("View_Policy")) {
            

            session.setAttribute("rto_city", rto_city);
            session.setAttribute("rto_code", rto_code);
            session.setAttribute("Fuel_Use", Fuel_Use);
                        session.setAttribute("carcc", carcc);

            session.setAttribute("Rdate", Rdate);
            session.setAttribute("car_price", car_brand);
            session.setAttribute("txt_Cname", txt_Cname);
            session.setAttribute("tName", txt_name);
            session.setAttribute("mobile", mobile);
            resp.sendRedirect("dynamic_car_page.jsp");
        }
    }
}
