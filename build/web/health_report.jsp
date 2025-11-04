<%-- 
    Document   : health_report
    Created on : May 6, 2023, 1:28:34 PM
    Author     : ajit
--%>
<%@page import="com.mysql.jdbc.Connection"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%
 
            Connection con=null;
 
           Mydao ad = new Mydao();
            con = ad.getConnection();
 
 
 
 
 
            Map parameters = new HashMap();
            parameters.put("param1", "PH2011-001");
 
            JasperReport report = JasperCompileManager.compileReport("health_holder_report.jrxml");
  JasperPrint print = JasperFillManager.fillReport(report, parameters, con);
 
 
 
 
 
                        String  destFile = "NAME OF PDF FILE";
 
 
                        JasperExportManager.exportReportToPdfFile(print,destFile);
                        out.println("PDF created ");
 
 
 
 
 
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
    </body>
</html>
