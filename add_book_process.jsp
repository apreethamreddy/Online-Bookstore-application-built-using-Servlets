<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Book Added</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f9; text-align: center; padding: 50px; }
        .message-box { 
            width: 500px; 
            margin: 50px auto; 
            padding: 20px; 
            border-radius: 8px; 
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            border: 1px solid #800080;
            background-color: #fff;
        }
        h1 { color: #800080; }
        .success { color: green; font-weight: bold; }
        .error { color: red; font-weight: bold; }
    </style>
</head>
<body>
    <% 
        // SECURITY CHECK: Ensure only logged-in admin can access this page
        if (session.getAttribute("isAdmin") == null || !"true".equals(session.getAttribute("isAdmin"))) {
            response.sendRedirect("admin.jsp");
            return;
        }

        String title = request.getParameter("title");
        String category = request.getParameter("category");
        String priceStr = request.getParameter("price");

        // Basic check for empty fields
        if (title == null || title.trim().isEmpty() || category == null || category.trim().isEmpty() || priceStr == null || priceStr.trim().isEmpty()) {
            out.println("<div class='message-box'><p class='error'>Error: All fields are required!</p>");
            out.println("<a href='add_book.jsp'>&larr; Go Back</a></div>");
            return;
        }

        Connection con = null;
        PreparedStatement pstmt = null;
        String message = "";
        
        // Database details (using your 'bookstoredb' and XAMPP defaults)
        String url = "jdbc:mysql://localhost:3306/bookstoredb";
        String user = "root";
        String pass = "";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, user, pass);
            
            String sql = "INSERT INTO inventory (title, category, price) VALUES (?, ?, ?)";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, title);
            pstmt.setString(2, category);
            
            // Convert price string to BigDecimal/Double if necessary, or just set it as String for simplicity here
            pstmt.setString(3, priceStr); 
            
            int rowsInserted = pstmt.executeUpdate();
            
            if (rowsInserted > 0) {
                message = "<p class='success'>✅ Book added successfully!</p>";
                message += "<p>Title: " + title + "</p>";
                message += "<p>Price: $" + priceStr + "</p>";
            } else {
                message = "<p class='error'>❌ Failed to insert the book listing.</p>";
            }

        } catch (SQLException e) {
            message = "<p class='error'>Database Error: " + e.getMessage() + "</p>";
        } catch (Exception e) {
            message = "<p class='error'>Error: " + e.getMessage() + "</p>";
        } finally {
            if (pstmt != null) try { pstmt.close(); } catch (SQLException ignore) {}
            if (con != null) try { con.close(); } catch (SQLException ignore) {}
        }
    %>
    
    <div class="message-box">
        <h1>Admin Action Status</h1>
        <%= message %>
        <p><a href="add_book.jsp">Add Another Book</a></p>
        <p><a href="admin_dashboard.jsp">Back to Dashboard</a></p>
    </div>
</body>
</html>