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
@WebServlet(name = "v_payment", urlPatterns = {"/v_payment"})
public class v_payment extends HttpServlet {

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
            
             String query1;
            query1 = "insert into v_profile(profile_id,txt_Full_Name,txt_Aadhaar,txt_Pan,txt_Date,txt_Gender,txt_Maritial,txt_Occupation,txt_Address,txt_Email,txtMobile1,txt_Mobile2,txt_Taluka,txt_State,txt_Country,txt_PIN_Code)values"
                    + "('" + session.getAttribute("txt_Id") + "','" +  session.getAttribute("txt_Full_Name")+ "','" +  session.getAttribute("txt_Aadhaar")    + "','" + session.getAttribute("txt_Pan")  + "','" + session.getAttribute("txt_Date")  + "','" + session.getAttribute("txt_Gender")  + "','" + session.getAttribute("txt_Maritial")  + "','" + session.getAttribute("txt_Occupation")  + "','" + session.getAttribute("txt_Address")  + "','" + session.getAttribute("txt_Email")  + "','" + session.getAttribute("txtMobile1")  + "','" + session.getAttribute("txt_Mobile2")  + "','" + session.getAttribute("txt_Taluka")  + "','" + session.getAttribute("txt_State")  + "','" + session.getAttribute("txt_Country")  + "','" + session.getAttribute("txt_PIN_Code")  + "')";
            String result = db.Query(query1, "Record Inserted");
            out.println(result);
            
            
            
              
            String query2;
            query2 = "insert into vechicle(vid,_Model_Name,txt_Model_No,txt_Manufacture,rto_city,txt_Registration_No,txt_Type_Of_Body,txt_Colour_OF_Vechical,txt_Chessis_No,Engine_No1,txt_Date_Of_Registration,txt_Fuel_Use)values"
                    + "('" + session.getAttribute("txt_Id") + "','" +session.getAttribute("Model_Name")  + "','" +session.getAttribute("txt_Model_No")  + "','" +session.getAttribute("txt_Manufacture")  + "','"+session.getAttribute("rto_city") +"','" +session.getAttribute("txt_Registration_No")  + "','" +session.getAttribute("txt_Type_Of_Body")  + "','" +session.getAttribute("txt_Colour_OF_Vechical")  + "','" +session.getAttribute("txt_Chessis_No")  + "','" +session.getAttribute("txt_Engine_No")  + "','" + session.getAttribute("txt_Date_Of_Registration")  + "','" +session.getAttribute("txt_Fuel_Use")  + "')";
            String result2 = db.Query(query2, "Record Inserted");
            out.println(result2);

            
            
             String query3;
            query3 = "insert into vechicle_document(D_id,txt_Document_Name1,txt_document1,txt_Document_Name2,txt_Document2,txt_Sign,license)values"
                    + "('" + session.getAttribute("txt_Id") + "','" + session.getAttribute("txt_Document_Name1") + "','" + session.getAttribute("txt_document1") + "','"+ session.getAttribute("txt_Document_Name2") +"','" + session.getAttribute("txt_Document2") + "','img/" + session.getAttribute("txt_Sign") + "','"+session.getAttribute("license")+"')";
            String result3 = db.Query(query3, "Record Inserted");
            out.println(result3);
            
             
              String query4;
            query4 = "insert into vechicle_nominee(nom_id,txt_Nominee_Name,txt_Relation_With_Nominee,txt_Dob,txt_Age)values('" + session.getAttribute("txt_Id") + "','" + session.getAttribute("txt_Nominee_Name") + "','" + session.getAttribute("txt_Relation_With_Nominee") + "','" + session.getAttribute("txt_Dob") + "','" + session.getAttribute("txt_Age") + "')";
            String result4 = db.Query(query4, "Record Inserted");
            out.println(result4);
            
              
               String query5;
            query5= "insert into buy_v_policy(p_id,policy_id,policy_name,holder_name,car_name,car_price,engin_cc,car_no,policy_category,p_price,start_date,end_date)values('" + session.getAttribute("txt_Id") + "','"+session.getAttribute("txt_PolicyId") +"','" + session.getAttribute("txt_Policy_Name") + "','" + session.getAttribute("txt_Full_Name") + "','" + session.getAttribute("Model_Name") + "','" + session.getAttribute("car_price") + "','"+ session.getAttribute("cc") +"','" + session.getAttribute("txt_Model_No") + "','"+session.getAttribute("txt_Cname") +"','"+session.getAttribute("txt_Price") +"','" + startdate + "','"+enddate+"')";   
            String result5 = db.Query(query5, "Record Inserted");
            out.println(result5);
//              resp.sendRedirect("view_car_buy_policy.jsp");
             resp.setContentType("text/html;charset=UTF-8");
      out.println("<script type=\"text/javascript\">");
      out.println("alert('Policy Buy successfully');");
      out.println("location='view_car_buy_policy.jsp';");
      out.println("</script>");
        }
    
    
    
    }
  
    
    
   
}
