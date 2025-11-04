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
@WebServlet(name = "Home_Property_Details", urlPatterns = {"/Home_Property_Details"})
public class Home_Property_Details extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();

        PrintWriter out = resp.getWriter();
        String txt_House_No = req.getParameter("txt_House_No");
        String txt_Block_No = req.getParameter("txt_Block_No");
        String txt_Building_Name = req.getParameter("txt_Building_Name");
        String txt_Street = req.getParameter("txt_Street");
        String txt_city = req.getParameter("txt_city");
        String txt_district = req.getParameter("txt_district");
        String txt_state = req.getParameter("txt_state");
        String txt_Pin = req.getParameter("txt_Pin");
        String txt_country = req.getParameter("txt_country");
        String btn2 = req.getParameter("sole_owner");
        String txt_Co_applicant_Name = req.getParameter("txt_Co_applicant_Name");
        String txt_Co_applicant_dob = req.getParameter("txt_Co_applicant_dob");
        String under_construction = req.getParameter("under_construction");
        String txt_y_OF_Costruction = req.getParameter("txt_y_OF_Costruction");
        String txt_comp_date = req.getParameter("txt_comp_date");
        String txt_Construction_details = req.getParameter("txt_Construction_details");
        String txt_area = req.getParameter("txt_area");
        String txt_value = req.getParameter("txt_value");
        String btn = req.getParameter("btn1");

        out.println(txt_House_No);
        out.println(txt_Block_No);
        out.println(txt_Building_Name);
        out.println(txt_Street);
        out.println(txt_city);
        out.println(txt_district);
        out.println(txt_state);
        out.println(txt_Pin);
        out.println(txt_country);
        out.println(btn2);
        out.println(txt_Co_applicant_Name);
        out.println(txt_Co_applicant_dob);
        out.println(under_construction);
        out.println(txt_y_OF_Costruction);
        out.println(txt_comp_date);
        out.println(txt_Construction_details);
        out.println(txt_area);
        out.println(txt_value);

        out.println(btn);


        DatabaseConnection db = new DatabaseConnection();
        out.println(db.ConnectDB());

        if (btn.equals("Save")) {
          
            session.setAttribute("txt_House_No", txt_House_No);
            session.setAttribute("txt_Block_No", txt_Block_No);
            session.setAttribute("txt_Building_Name", txt_Building_Name);
            session.setAttribute("txt_Street", txt_Street);
            session.setAttribute("txt_city", txt_city);
            session.setAttribute("txt_district", txt_district);
            session.setAttribute("txt_state1", txt_state);
            session.setAttribute("txt_Pin", txt_Pin);
            session.setAttribute("txt_country1", txt_country);
            session.setAttribute("btn2", btn2);
            session.setAttribute("txt_Co_applicant_Name", txt_Co_applicant_Name);
            session.setAttribute("txt_Co_applicant_dob", txt_Co_applicant_dob);
            session.setAttribute("under_construction", under_construction);
            session.setAttribute("txt_y_OF_Costruction", txt_y_OF_Costruction);
            session.setAttribute("txt_comp_date", txt_comp_date);
            session.setAttribute("txt_Construction_details", txt_Construction_details);
            session.setAttribute("txt_area", txt_area);
            session.setAttribute("txt_value", txt_value);
            resp.sendRedirect("Home_Document_Details.jsp");

        }

    }
}
