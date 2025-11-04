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
@WebServlet(name = "V_Profile", urlPatterns = {"/V_Profile"})
public class V_Profile extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out = resp.getWriter();

 HttpSession session = req.getSession();
        String txt_Full_Name = req.getParameter("txt_Full_Name");
        String txt_Aadhaar = req.getParameter("txt_Aadhaar");


        String txt_Pan = req.getParameter("txt_Pan");
        String txt_Date = req.getParameter("txt_Date");
        String txt_Gender = req.getParameter("txt_Gender");
        String txt_Maritial = req.getParameter("txt_Maritial");
        String txt_Occupation = req.getParameter("txt_Occupation");

        String txt_Address = req.getParameter("txt_Address");
        String txt_Email = req.getParameter("txt_Email");
        String txtMobile1 = req.getParameter("txtMobile1");
        String txt_Mobile2 = req.getParameter("txt_Mobile2");



        String txt_Taluka = req.getParameter("txt_Taluka");
        String txt_State = req.getParameter("txt_State");
        String txt_Country = req.getParameter("txt_Country");
        String txt_PIN_Code = req.getParameter("txt_PIN_Code");



        String btn = req.getParameter("btn1");





        out.println(txt_Full_Name);
        out.println(txt_Aadhaar);
        out.println(txt_Pan);
        out.println(txt_Date);
        out.println(txt_Gender);
        out.println(txt_Maritial);
        out.println(txt_Occupation);

        out.println(txt_Address);
        out.println(txt_Email);
        out.println(txtMobile1);
        out.println(txt_Mobile2);
        out.println(txt_Taluka);
        out.println(txt_State);


        out.println(txt_Country);
        out.println(txt_PIN_Code);

        out.println(btn);
            
       DatabaseConnection db=new DatabaseConnection();
        out.println(db.ConnectDB());
        
         if (btn.equals("Save")) {
//            String query1;
//            query1 = "insert into v_profile(profile_id,txt_Full_Name,txt_Aadhaar,txt_Pan,txt_Date,txt_Gender,txt_Maritial,txt_Occupation,txt_Address,txt_Email,txtMobile1,txt_Mobile2,txt_Taluka,txt_State,txt_Country,txt_PIN_Code)values('" + session.getAttribute("txt_Id") + "','"+ txt_Full_Name + "','" + txt_Aadhaar + "','" + txt_Pan + "','" + txt_Date + "','" + txt_Gender + "','" + txt_Maritial + "','" + txt_Occupation + "','" + txt_Address + "','" + txt_Email + "','" + txtMobile1 + "','" + txt_Mobile2 + "','" + txt_Taluka + "','" + txt_State + "','"+txt_Country+"','"+txt_PIN_Code+"')";
//            String result = db.Query(query1, "Record Inserted");
//            out.println(result);
            
            
             session.setAttribute("txt_Full_Name", txt_Full_Name);
            session.setAttribute("txt_Aadhaar", txt_Aadhaar);
            session.setAttribute("txt_Pan", txt_Pan);
            session.setAttribute("txt_Date", txt_Date);
            session.setAttribute("txt_Gender", txt_Gender);
            session.setAttribute("txt_Maritial", txt_Maritial);
            session.setAttribute("txt_Occupation", txt_Occupation);
            session.setAttribute("txt_Address", txt_Address);
            session.setAttribute("txt_Email", txt_Email);
            session.setAttribute("txtMobile1", txtMobile1);
            session.setAttribute("txt_Mobile2", txt_Mobile2);
            session.setAttribute("txt_Taluka", txt_Taluka);
            session.setAttribute("txt_State", txt_State);
            session.setAttribute("txt_Country", txt_Country);
            session.setAttribute("txt_PIN_Code", txt_PIN_Code);
            
                        resp.sendRedirect("Vechicle.jsp");

//            
//             String query1;
//            query1 = "insert into v_profile(profile_id,txt_Full_Name,txt_Aadhaar,txt_Pan,txt_Date,txt_Gender,txt_Maritial,txt_Occupation,txt_Address,txt_Email,txtMobile1,txt_Mobile2,txt_Taluka,txt_State,txt_Country,txt_PIN_Code)values"
//                    + "('" + session.getAttribute("txt_Id") + "','" +  session.getAttribute("txt_Full_Name")+ "','" +  session.getAttribute("txt_Aadhaar")    + "','" + session.getAttribute("txt_Pan")  + "','" + session.getAttribute("txt_Date")  + "','" + session.getAttribute("txt_Gender")  + "','" + session.getAttribute("txt_Maritial")  + "','" + session.getAttribute("txt_Occupation")  + "','" + session.getAttribute("txt_Address")  + "','" + session.getAttribute("txt_Email")  + "','" + session.getAttribute("txtMobile1")  + "','" + session.getAttribute("txt_Mobile2")  + "','" + session.getAttribute("txt_Taluka")  + "','" + session.getAttribute("txt_State")  + "','" + session.getAttribute("txt_Country")  + "','" + session.getAttribute("txt_PIN_Code")  + "')";
//            String result = db.Query(query1, "Record Inserted");
//            out.println(result);
//            


        }
    }
}