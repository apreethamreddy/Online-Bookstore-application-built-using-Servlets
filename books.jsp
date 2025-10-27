<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Book List</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f0f4c3; text-align: center; padding: 30px; }
        h1 { color: #558b2f; }
        table { width: 80%; margin: 20px auto; border-collapse: collapse; background-color: white; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        th, td { border: 1px solid #c5e1a5; padding: 12px; text-align: left; }
        th { background-color: #8bc34a; color: white; }
        tr:nth-child(even) { background-color: #f9fbe7; }
        .back-link { margin-top: 30px; display: inline-block; color: #558b2f; text-decoration: none; font-weight: bold; }
    </style>
</head>
<body>
    <%
        String selectedCategory = request.getParameter("cat");
        if (selectedCategory == null) {
            selectedCategory = "All Books";
        }
    %>
    <h1>Books in <%= selectedCategory %></h1>

    <table>
        <tr><th>Title</th><th>Category</th><th>Price</th></tr>
    <%
        String url = "jdbc:mysql://localhost:3306/bookstoredb";
        String user = "root";
        String pass = "";

        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        String sql;
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, user, pass);
            
            if ("All Books".equals(selectedCategory)) {
                sql = "SELECT title, category, price FROM inventory ORDER BY title";
                pstmt = con.prepareStatement(sql);
            } else {
                sql = "SELECT title, category, price FROM inventory WHERE category = ? ORDER BY title";
                pstmt = con.prepareStatement(sql);
                pstmt.setString(1, selectedCategory);
            }

            rs = pstmt.executeQuery();

            while (rs.next()) {
                out.println("<tr>");
                out.println("<td>" + rs.getString("title") + "</td>");
                out.println("<td>" + rs.getString("category") + "</td>");
                out.println("<td>$" + rs.getBigDecimal("price") + "</td>");
                out.println("</tr>");
            }
        } catch (Exception e) {
            out.println("<tr><td colspan='3' style='color:red;'>Database Error: " + e.getMessage() + "</td></tr>");
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
            if (pstmt != null) try { pstmt.close(); } catch (SQLException ignore) {}
            if (con != null) try { con.close(); } catch (SQLException ignore) {}
        }
    %>
    </table>

    <a href="index.jsp" class="back-link">&larr; Back to Categories</a>
</body>
</html>