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
@WebServlet(name = "credit_card_payment", urlPatterns = {"/credit_card_payment"})
public class credit_card_payment extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out = resp.getWriter();
        HttpSession session = req.getSession();
        String startdate = req.getParameter("startdate");
        String enddate = req.getParameter("enddate");
        out.println(startdate);
        out.println(enddate);
        String btn = req.getParameter("btn1");
        out.println(btn);
        DatabaseConnection db = new DatabaseConnection();
        out.println(db.ConnectDB());
        if (btn.equals("Submit")) {

            String query1;
            query1 = "insert into health_profile_details(profile_id,txt_Full_Name,txt_Aadhaar,txt_Pan,txt_Date,txt_Gender,txt_Maritial,txt_Occupation,txt_Address,txt_Email,txtMobile1,txt_Mobile2,txt_Taluka,txt_State,txt_Country,txt_PIN_Code)values"
                    + "('" + session.getAttribute("txt_Id") + "','" + session.getAttribute("txt_Full_Name") + "','" + session.getAttribute("txt_Aadhaar") + "','" + session.getAttribute("txt_Pan") + "','" + session.getAttribute("txt_Date") + "','" + session.getAttribute("txt_Gender") + "','" + session.getAttribute("txt_Maritial") + "','" + session.getAttribute("txt_Occupation") + "','" + session.getAttribute("txt_Address") + "','" + session.getAttribute("txt_Email") + "','" + session.getAttribute("txtMobile1") + "','" + session.getAttribute("txt_Mobile2") + "','" + session.getAttribute("txt_Taluka") + "','" + session.getAttribute("txt_State") + "','" + session.getAttribute("txt_Country") + "','" + session.getAttribute("txt_PIN_Code") + "')";
            String result = db.Query(query1, "Record Inserted");
            out.println(result);


            String query2;
            query2 = "insert into healt_insured_p(D_id,pname,prelation,gender,dob,height,weight)values "
                    + "('" + session.getAttribute("txt_Id") + "','" + session.getAttribute("txt_first_p") + "','" + session.getAttribute("txt_relation_first_P") + "','" + session.getAttribute("gender_of_first_p") + "','" + session.getAttribute("txt_dob_of_first_p") + "','" + session.getAttribute("height") + "','" + session.getAttribute("weight") + "')";
            String result2 = db.Query(query2, "Record Inserted");
            out.println(result2);


            String query3;
            query3 = "insert into health_document(D_id,pimage,txt_Document_Name1,txt_document1,txt_Document2,txt_Sign)values"
                    + "('" + session.getAttribute("txt_Id") + "','" + session.getAttribute("images1") + "','" + session.getAttribute("txt_Document_Name1") + "','" + session.getAttribute("txt_document1") + "','" + session.getAttribute("txt_Document2") + "','img/" + session.getAttribute("txt_Sign") + "')";
            String result3 = db.Query(query3, "Record Inserted");
            out.println(result3);



            String query4;
            query4 = "insert into health_nominee(nom_id,txt_Nominee_Name,txt_Relation_With_Nominee,txt_Dob,txt_Age)values('" + session.getAttribute("txt_Id") + "','" + session.getAttribute("txt_Nominee_Name") + "','" + session.getAttribute("txt_Relation_With_Nominee") + "','" + session.getAttribute("txt_Dob") + "','" + session.getAttribute("txt_Age") + "')";
            String result4 = db.Query(query4, "Record Inserted");
            out.println(result4);
            String query5;

            query5 = "insert into health_payment(p_id,p_name,holder_name,insured_person,relation,nommine_name,coverprice,price,startdate,end_date)values('" + session.getAttribute("txt_Id") + "','" + session.getAttribute("txt_Policy_Name") + "','" + session.getAttribute("txt_Full_Name") + "','" + session.getAttribute("txt_first_p") + "','" + session.getAttribute("txt_relation_first_P") + "','" + session.getAttribute("txt_Nominee_Name") + "','" + session.getAttribute("coverprice") + "','" + session.getAttribute("buyprice") + "','" + startdate + "','" + enddate + "')";
            String result5 = db.Query(query5, "Record Inserted");
            out.println(result5);
//             resp.sendRedirect("view_health_buy_policy.jsp");
             resp.setContentType("text/html;charset=UTF-8");
      out.println("<script type=\"text/javascript\">");
      out.println("alert('Policy Buy successfully');");
      out.println("location='view_health_buy_policy.jsp';");
      out.println("</script>");
        }

    }
}
