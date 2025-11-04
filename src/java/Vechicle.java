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
@WebServlet(name = "Vechicle", urlPatterns = {"/Vechicle"})
public class Vechicle extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out = resp.getWriter();
        HttpSession session = req.getSession();


        String Model_Name = req.getParameter("txt_Model_Name");
        String txt_Model_No = req.getParameter("txt_Model_No");
        String txt_Manufacture = req.getParameter("txt_Manufacture");
         String rto_city = req.getParameter("rto_city");
        String txt_Registration_No = req.getParameter("txt_Registration_No");
        String txt_Type_Of_Body = req.getParameter("txt_Type_Of_Body");
        String txt_Colour_OF_Vechical = req.getParameter("txt_Colour_OF_Vechical");
        String txt_Chessis_No = req.getParameter("txt_Chessis_No");
        String txt_Engine_No = req.getParameter("Engine_No");
        String txt_Date_Of_Registration = req.getParameter("txt_Date_Of_Registration");
        String txt_Fuel_Use = req.getParameter("txt_Fuel_Use");
        String btn = req.getParameter("btn1");





        out.println(Model_Name);
        out.println(txt_Model_No);
        out.println(txt_Manufacture);
        out.println(rto_city);
        out.println(txt_Registration_No);
        out.println(txt_Type_Of_Body);
        out.println(txt_Colour_OF_Vechical);
        out.println(txt_Chessis_No);


        out.println(txt_Engine_No);
        out.println(txt_Date_Of_Registration);
        out.println(txt_Fuel_Use);

        out.println(btn);


        DatabaseConnection db = new DatabaseConnection();
        out.println(db.ConnectDB());



        if (btn.equals("Save")) {


            session.setAttribute("Model_Name", Model_Name);
            session.setAttribute("txt_Model_No", txt_Model_No);
            session.setAttribute("txt_Manufacture", txt_Manufacture);
            session.setAttribute("rto_city", rto_city);
            session.setAttribute("txt_Registration_No", txt_Registration_No);
            session.setAttribute("txt_Type_Of_Body", txt_Type_Of_Body);
            session.setAttribute("txt_Colour_OF_Vechical", txt_Colour_OF_Vechical);
            session.setAttribute("txt_Chessis_No", txt_Chessis_No);
            session.setAttribute("txt_Engine_No", txt_Engine_No);
            session.setAttribute("txt_Date_Of_Registration", txt_Date_Of_Registration);
            session.setAttribute("txt_Fuel_Use", txt_Fuel_Use);
//         session.setAttribute("txt_Mobile2", txt_Mobile2);

                        resp.sendRedirect("V_Document.jsp");

        }

    }
}
