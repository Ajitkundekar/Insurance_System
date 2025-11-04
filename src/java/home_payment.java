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
@WebServlet(name = "home_payment", urlPatterns = {"/home_payment"})
public class home_payment extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out = resp.getWriter();
        HttpSession session = req.getSession();
        String startdate = req.getParameter("startdate");
        String enddate = req.getParameter("enddate") ;
          out.println(startdate);
            out.println(enddate);
        String btn = req.getParameter("btn1");
        out.println(btn);
        DatabaseConnection db = new DatabaseConnection();
        out.println(db.ConnectDB());
        if (btn.equals("Submit")) {

//         
            
             String query1;
            query1 = "insert into home_profile_details(profile_id,txt_Full_Name,txt_Aadhaar,txt_Pan,txt_Date,txt_Gender,txt_Maritial,txt_Occupation,txt_Address,txt_Email,txtMobile1,txt_Mobile2,txt_Taluka,txt_State,txt_Country,txt_PIN_Code)values"
                    + "('" + session.getAttribute("txt_Id") + "','" +  session.getAttribute("txt_Full_Name")+ "','" +  session.getAttribute("txt_Aadhaar")    + "','" + session.getAttribute("txt_Pan")  + "','" + session.getAttribute("txt_Date")  + "','" + session.getAttribute("txt_Gender")  + "','" + session.getAttribute("txt_Maritial")  + "','" + session.getAttribute("txt_Occupation")  + "','" + session.getAttribute("txt_Address")  + "','" + session.getAttribute("txt_Email")  + "','" + session.getAttribute("txtMobile1")  + "','" + session.getAttribute("txt_Mobile2")  + "','" + session.getAttribute("txt_Taluka")  + "','" + session.getAttribute("txt_State")  + "','" + session.getAttribute("txt_Country")  + "','" + session.getAttribute("txt_PIN_Code")  + "')";
            String result = db.Query(query1, "Record Inserted");
            out.println(result);
            
            
              String query2;
            query2 = "insert into home_property_details(id,txt_House_No,txt_Block_No,txt_Building_Name,txt_Street,txt_city,txt_district,txt_state,txt_Pin,txt_country,sole_owner,txt_Co_applicant_Name,txt_Co_applicant_dob,under_construction,txt_y_OF_Costruction,txt_comp_date,txt_Construction_details,txt_area,txt_value)values"
                    + "('" + session.getAttribute("txt_Id") + "','" +session.getAttribute("txt_House_No")  + "','" + session.getAttribute("txt_Block_No") + "','" +session.getAttribute("txt_Building_Name")  + "','" +session.getAttribute("txt_Street")  + "','" +session.getAttribute("txt_city")  + "','" +session.getAttribute("txt_district")  + "','" +session.getAttribute("txt_state1")  + "','" +session.getAttribute("txt_Pin")  + "','" +session.getAttribute("txt_country1")  + "','" +session.getAttribute("btn2")  + "','" +session.getAttribute("txt_Co_applicant_Name")  + "','" +session.getAttribute("txt_Co_applicant_dob")  + "','" +session.getAttribute("under_construction")  + "','" +session.getAttribute("txt_y_OF_Costruction")  + "','" +session.getAttribute("txt_comp_date")  + "','" +session.getAttribute("txt_Construction_details")  + "','" +session.getAttribute("txt_area")  + "','" +session.getAttribute("txt_value")  + "')";
            String result2 = db.Query(query2, "Record Inserted");
            out.println(result2);
            
            
            
               String query3;
            query3 = "insert into home_document(D_id,txt_Document_Name1,txt_document1,txt_Document_Name2,txt_Document2,txt_Sign)values"
                    + "('" + session.getAttribute("txt_Id") + "','" + session.getAttribute("txt_Document_Name1") + "','" + session.getAttribute("txt_document1") + "','" + session.getAttribute("txt_Document_Name2") + "','" + session.getAttribute("txt_Document2") + "','img/" + session.getAttribute("txt_Sign") + "')";
            String result3 = db.Query(query3, "Record Inserted");
            out.println(result3);
            
            
             String query4;
            query4 = "insert into home_nominee(nom_id,txt_Nominee_Name,txt_Relation_With_Nominee,txt_Dob,txt_Age)values('" + session.getAttribute("txt_Id") + "','" + session.getAttribute("txt_Nominee_Name") + "','" + session.getAttribute("txt_Relation_With_Nominee") + "','" + session.getAttribute("txt_Dob") + "','" + session.getAttribute("txt_Age") + "')";
            String result4 = db.Query(query4, "Record Inserted");
            out.println(result4);
            
               String query5;
            query5= "insert into buy_home_policy(p_id,p_name,holder_name,nominee,category,approx_home_price,p_price,start_date,end_date,cover_type)values('" + session.getAttribute("txt_Id") + "','" + session.getAttribute("txt_Policy_Name") + "','" + session.getAttribute("txt_Full_Name") + "','" + session.getAttribute("txt_Nominee_Name") + "','" + session.getAttribute("property_type") + "','"+ session.getAttribute("build_value") +"','" + session.getAttribute("txt_Price") + "','" + startdate + "','"+enddate+"','"+session.getAttribute("property_cover") +"')";   
            String result5 = db.Query(query5, "Record Inserted");
            out.println(result5);
//              resp.sendRedirect("view_Home_buy_policy.jsp");
             resp.setContentType("text/html;charset=UTF-8");
      out.println("<script type=\"text/javascript\">");
      out.println("alert('Policy Buy successfully');");
      out.println("location='view_Home_buy_policy.jsp';");
      out.println("</script>");
    }

   
}}
