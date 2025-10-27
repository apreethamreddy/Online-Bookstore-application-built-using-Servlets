<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    // Invalidate the current session (log out the user)
    session.invalidate(); 
    // Redirect back to the home page
    response.sendRedirect("index.jsp");
%>