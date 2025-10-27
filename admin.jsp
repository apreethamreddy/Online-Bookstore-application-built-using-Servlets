<%@page import="java.sql.*, javax.servlet.http.HttpSession"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f9; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .login-container { background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); width: 300px; text-align: center; }
        h2 { color: #800080; margin-bottom: 20px; }
        input[type="text"], input[type="password"] { width: 90%; padding: 10px; margin-bottom: 15px; border: 1px solid #ccc; border-radius: 4px; }
        input[type="submit"] { background-color: #800080; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; font-size: 1em; }
        input[type="submit"]:hover { background-color: #6a0dad; }
        a { color: #555; text-decoration: none; display: block; margin-top: 15px; }
        .error { color: red; margin-bottom: 10px; }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>Admin Login</h2>
        <%
            String error = "";
            if ("POST".equalsIgnoreCase(request.getMethod())) {
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                
                String url = "jdbc:mysql://localhost:3306/bookstoredb";
                String user = "root";
                String pass = "";
                
                Connection con = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection(url, user, pass);
                    String sql = "SELECT full_name FROM admins WHERE username = ? AND password = ?";
                    pstmt = con.prepareStatement(sql);
                    pstmt.setString(1, username);
                    pstmt.setString(2, password);

                    rs = pstmt.executeQuery();

                    if (rs.next()) {
                        // Login Success: Create/Get Session and Redirect
                        session.setAttribute("adminName", rs.getString("full_name")); // Use the implicit 'session' object
                        session.setAttribute("isAdmin", "true");
                        
                        response.sendRedirect("admin_dashboard.jsp");
                        return;
                    } else {
                        error = "Invalid username or password.";
                    }
                } catch (Exception e) {
                    error = "Server Error: " + e.getMessage();
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
                    if (pstmt != null) try { pstmt.close(); } catch (SQLException ignore) {}
                    if (con != null) try { con.close(); } catch (SQLException ignore) {}
                }
            }
            
            if (!error.isEmpty()) {
                out.println("<p class='error'>" + error + "</p>");
            }
        %>
        <form method="post">
            <input type="text" name="username" placeholder="Username" required><br>
            <input type="password" name="password" placeholder="Password" required><br>
            <input type="submit" value="Log In">
        </form>
        <a href="index.jsp">← Back to Bookstore</a>
    </div>
</body>
</html>