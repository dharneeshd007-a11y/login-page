<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // JAVA LOGIC -------------------------
    String user = request.getParameter("username");

    // Store in Session
    if (user != null && !user.trim().isEmpty()) {
        session.setAttribute("sessionName", user);
    }

    // Retrieve from Session
    String name = (String) session.getAttribute("sessionName");

    // Security Check
    if (name == null) {
        response.sendRedirect("login.html");
        return;
    }
    // ------------------------------------
%>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome</title>
    <style>
        /* Reuse the same colorful theme for consistency */
        body {
            margin: 0; height: 100vh;
            display: flex; justify-content: center; align-items: center;
            background: linear-gradient(135deg, #2af598 0%, #009efd 100%); /* Green-Blue Gradient */
            font-family: 'Segoe UI', sans-serif;
        }
        .dashboard-card {
            background: white; padding: 50px; border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2); text-align: center; width: 400px;
        }
        h1 { color: #009efd; }
        p { color: #555; line-height: 1.6; }
        .user-badge {
            background-color: #e0f7fa; color: #006064;
            padding: 5px 15px; border-radius: 20px; font-weight: bold;
        }
        .logout-btn {
            display: inline-block; margin-top: 20px; padding: 10px 25px;
            background: #ff6b6b; color: white; text-decoration: none;
            border-radius: 25px; transition: background 0.3s;
        }
        .logout-btn:hover { background: #ee5253; }
    </style>
</head>
<body>

    <div class="dashboard-card">
        <h1>Hello!</h1>
        <p>Welcome back, <span class="user-badge"><%= name %></span></p>
        <p>Your session is active. You can refresh this page and your name will stay here!</p>
        
        <a href="logout.jsp" class="logout-btn">Logout securely</a>
    </div>

</body>
</html>