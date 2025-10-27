<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add New Book</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f9; color: #333; text-align: center; padding: 30px; }
        .container { 
            width: 400px; 
            margin: 30px auto; 
            background-color: white; 
            padding: 20px; 
            border-radius: 8px; 
            box-shadow: 0 4px 8px rgba(0,0,0,0.1); 
        }
        h1 { color: #800080; }
        label { display: block; text-align: left; margin: 10px 0 5px 0; font-weight: bold; }
        input[type="text"] { 
            width: calc(100% - 22px); 
            padding: 10px; 
            margin-bottom: 15px; 
            border: 1px solid #ccc; 
            border-radius: 4px; 
        }
        input[type="submit"] { 
            background-color: #800080; 
            color: white; 
            padding: 10px 20px; 
            border: none; 
            border-radius: 4px; 
            cursor: pointer; 
            font-size: 1em; 
            margin-top: 10px;
        }
        input[type="submit"]:hover { background-color: #6a0dad; }
        .back-link { display: block; margin-top: 20px; color: #555; text-decoration: none; }
    </style>
</head>
<body>
    <% 
        // SECURITY CHECK: Ensure only logged-in admin can access this page
        if (session.getAttribute("isAdmin") == null || !"true".equals(session.getAttribute("isAdmin"))) {
            response.sendRedirect("admin.jsp");
            return;
        }
    %>
    <div class="container">
        <h1>Add New Book Listing</h1>
        
        <form action="add_book_process.jsp" method="post">
            
            <label for="title">Book Title:</label>
            <input type="text" id="title" name="title" required>

            <label for="category">Category:</label>
            <input type="text" id="category" name="category" required>
            
            <label for="price">Price (e.g., 25.99):</label>
            <input type="text" id="price" name="price" required pattern="\d+(\.\d{1,2})?">

            <input type="submit" value="Add Book to Inventory">
        </form>
        
        <a href="admin_dashboard.jsp" class="back-link">&larr; Back to Dashboard</a>
    </div>
</body>
</html>