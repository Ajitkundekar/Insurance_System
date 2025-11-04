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
@WebServlet(name = "Home_Document_Details", urlPatterns = {"/Home_Document_Details"})
public class Home_Document_Details extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();



        PrintWriter out = resp.getWriter();




        String txt_Document_Name1 = req.getParameter("txt_Document_Name1");
        String txt_document1 = req.getParameter("txt_document1");


        String txt_Document_Name2 = req.getParameter("txt_Document_Name2");
        String txt_Document2 = req.getParameter("txt_Document2");
        String txt_Sign = req.getParameter("txt_Sign");
        String btn = req.getParameter("btn1");



        out.println(txt_Document_Name1);
        out.println(txt_document1);
        out.println(txt_Document_Name2);
        out.println(txt_Document2);
        out.println(txt_Sign);
        out.println(btn);



        DatabaseConnection db = new DatabaseConnection();
        out.println(db.ConnectDB());

        if (btn.equals("Next")) {
         
            session.setAttribute("txt_Document_Name1", txt_Document_Name1);
            session.setAttribute("txt_document1", txt_document1);
            session.setAttribute("txt_Document_Name2", txt_Document_Name2);
            session.setAttribute("txt_Document2", txt_Document2);
            session.setAttribute("txt_Sign", txt_Sign);
            resp.sendRedirect("Home_Nominiee.jsp");
        }

    }
}
