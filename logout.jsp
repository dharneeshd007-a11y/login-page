<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    session.invalidate(); // Destroy session
%>
<!DOCTYPE html>
<html>
<head>
    <title>Logged Out</title>
    <style>
        body {
            margin: 0; height: 100vh;
            display: flex; justify-content: center; align-items: center;
            background: #f4f4f4; /* Simple grey background */
            font-family: 'Segoe UI', sans-serif;
        }
        .msg-box {
            text-align: center; color: #333;
        }
        h1 { color: #ff6b6b; font-size: 3em; margin: 0; }
    </style>
</head>
<body>
    <div class="msg-box">
        <h1>👋</h1>
        <h2>You have been logged out.</h2>
        <p>Redirecting to login...</p>
    </div>

    <script>
        // Automatically go back to login after 2 seconds
        setTimeout(function(){
            window.location.href = "login.html";
        }, 2000);
    </script>
</body>
</html>