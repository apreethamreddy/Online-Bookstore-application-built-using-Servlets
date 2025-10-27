<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Customer Orders</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; padding: 20px; }
        h1 { color: #800080; }
        table { width: 80%; margin: 15px auto; border-collapse: collapse; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        th { background-color: #800080; color: white; }
    </style>
</head>
<body>
    <% 
        // SECURITY CHECK
        if (session.getAttribute("isAdmin") == null || !"true".equals(session.getAttribute("isAdmin"))) {
            response.sendRedirect("admin.jsp");
            return;
        }
    %>
    <h1>Manage Customer Orders</h1>
    
    <table>
        <tr>
            <th>Order ID</th>
            <th>Customer</th>
            <th>Total</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
    <%
        String url = "jdbc:mysql://localhost:3306/bookstoredb";
        String user = "root";
        String pass = "";
        Connection con = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, user, pass);
            stmt = con.createStatement();
            
            rs = stmt.executeQuery("SELECT * FROM orders ORDER BY order_date DESC");

            while (rs.next()) {
                String status = rs.getString("status");
                
                out.println("<tr>");
                out.println("<td>" + rs.getInt("order_id") + "</td>");
                out.println("<td>" + rs.getString("customer_name") + "</td>");
                out.println("<td>$" + rs.getBigDecimal("total_amount") + "</td>");
                out.println("<td>" + status + "</td>");
                out.println("<td><a href='#' style='color:blue;'>Update</a></td>");
                out.println("</tr>");
            }
        } catch (Exception e) {
            out.println("<tr><td colspan='5' style='color:red;'>Database Error: " + e.getMessage() + "</td></tr>");
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
            if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
            if (con != null) try { con.close(); } catch (SQLException ignore) {}
        }
    %>
    </table>
    
    <p><a href="admin_dashboard.jsp">&larr; Back to Dashboard</a></p>
</body>
</html>