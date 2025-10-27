<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #e6e6fa; color: #333; text-align: center; padding: 50px; }
        h1 { color: #800080; }
        p { font-size: 1.2em; }
        .menu { margin-top: 30px; }
        .menu a { background-color: #800080; color: white; padding: 12px 25px; margin: 10px; text-decoration: none; border-radius: 5px; display: inline-block; font-weight: bold; }
        .menu a:hover { background-color: #6a0dad; }
        .logout { margin-top: 40px; }
        .warning { color: red; font-weight: bold; }
    </style>
</head>
<body>
    <% 
        // SECURITY CHECK
        if (session.getAttribute("isAdmin") == null || !"true".equals(session.getAttribute("isAdmin"))) {
            out.println("<p class='warning'>Access Denied. Please log in as an administrator.</p>");
            out.println("<p><a href='admin.jsp'>Go to Admin Login</a></p>");
            return;
        }
        
        String adminName = (String)session.getAttribute("adminName");
    %>
    
    <h1>Welcome, <%= adminName != null ? adminName : "Administrator" %>! 🛠️</h1>
    <p>This is your control panel for the Online Bookstore.</p>
    
    <div class="menu">
        <a href="index.jsp">View Bookstore (Public)</a>
        <a href="add_book.jsp">Add New Book Listing</a>
        <a href="manage_orders.jsp">Manage Orders</a>
    </div>
    
    <div class="logout">
        <a href="logout.jsp">Logout</a>
    </div>
</body>
</html>