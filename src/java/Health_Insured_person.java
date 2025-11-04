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
@WebServlet(name = "Health_Insured_person", urlPatterns = {"/Health_Insured_person"})
public class Health_Insured_person extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out = resp.getWriter();

        HttpSession session = req.getSession();
        String txt_first_p = req.getParameter("txt_first_p");


        String txt_relation_first_P = req.getParameter("txt_relation_first_P");
        String gender_of_first_p = req.getParameter("gender_of_first_p");
        String txt_dob_of_first_p = req.getParameter("txt_dob_of_first_p");
        String height = req.getParameter("height");
        String weight = req.getParameter("weight");



        String btn = req.getParameter("btn1");
         out.println(txt_first_p);
        out.println(txt_relation_first_P);
        out.println(gender_of_first_p);
        out.println(txt_dob_of_first_p);
        out.println(height);
        out.println(weight);
        out.println(btn);
        DatabaseConnection db = new DatabaseConnection();
        out.println(db.ConnectDB());

        if (btn.equals("Next")) {
            session.setAttribute("txt_first_p", txt_first_p);
            session.setAttribute("txt_relation_first_P", txt_relation_first_P);
            session.setAttribute("gender_of_first_p", gender_of_first_p);
            session.setAttribute("txt_dob_of_first_p", txt_dob_of_first_p);
              session.setAttribute("height", height);
            session.setAttribute("weight", weight);
            
            
            resp.sendRedirect("Health_Document.jsp");
           

        }


    }
}
