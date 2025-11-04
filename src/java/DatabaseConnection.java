import com.mysql.jdbc.Connection;
import com.mysql.jdbc.Statement;
import java.sql.DriverManager;

/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

/**
 *
 * @author HP
 */
public class DatabaseConnection {
    
    Connection cn=null;
    Statement st=null;
    
    String ConnectDB()
    {
        try
        {
            Class.forName("com.mysql.jdbc.Driver");
            
            
            cn=(Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/insurance_system", "root", "root");
            
            return("Database Connected");
        }
        
        catch(Exception ex)
        {
            return(ex.toString());
        }
    }
    
    String Query(String sql,String msg)
   {
       try
       {
           st=(Statement) cn.createStatement();
           st.executeUpdate(sql);
           return(msg);
       }catch(Exception ex)
       {
           return(ex.toString());
       }
   }
    
      String Delete(String sql)
       {
       try
       {
        st=(Statement)cn.createStatement();
       st.executeUpdate(sql);
       return "Record Deleted";
       
       
       }catch(Exception ex)
       {
          return  ex.toString();
       }}
      
          String Update(String sql)
       {
       try
       {
      st=(Statement)cn.createStatement();
       st.executeUpdate(sql);
       return "Record Updated";
       
       
       }catch(Exception ex)
       {
          return  ex.toString();
       }
       }
    
    
    
    
}