<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Online Bookstore Categories</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #e0f7fa; text-align: center; padding: 50px; }
        h1 { color: #00796b; border-bottom: 2px solid #00796b; padding-bottom: 10px; }
        .category-list { list-style: none; padding: 0; }
        .category-list li { margin: 10px; display: inline-block; }
        .category-list a {
            display: block;
            padding: 15px 30px;
            background-color: #00bcd4; /* Cyan */
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            transition: background-color 0.3s;
        }
        .category-list a:hover { background-color: #0097a7; }
    </style>
</head>
<body>
    <h1>📚 Browse Book Categories</h1>
    <ul class="category-list">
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
            
            rs = stmt.executeQuery("SELECT DISTINCT category FROM inventory ORDER BY category");

            while (rs.next()) {
                String category = rs.getString("category");
                out.println("<li><a href='books.jsp?cat=" + category + "'>" + category + "</a></li>");
            }
        } catch (Exception e) {
            out.println("<li style='color:red;'>Database Error: " + e.getMessage() + "</li>");
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
            if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
            if (con != null) try { con.close(); } catch (SQLException ignore) {}
        }
    %>
    </ul>
    <p style="margin-top: 30px;"><a href="admin.jsp">Admin Login</a></p>
</body>
</html>