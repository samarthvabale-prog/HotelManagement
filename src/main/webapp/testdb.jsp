<%@ page import="java.sql.*" %>
<%@ page import="com.util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Database Connection Test</title>
    <style>
        body { font-family: monospace; padding: 20px; background: #1e1e2e; color: #fff; }
        .pass { color: #4ade80; }
        .fail { color: #f87171; }
        .info { color: #fbbf24; }
        pre { background: #2d2d3d; padding: 15px; border-radius: 8px; overflow-x: auto; }
    </style>
</head>
<body>
<h1>🔌 Database Connection Diagnostic Tool</h1>

<%
    out.println("<h2>1. Testing MySQL Driver</h2>");
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        out.println("<p class='pass'>✓ MySQL JDBC Driver found!</p>");
    } catch (ClassNotFoundException e) {
        out.println("<p class='fail'>✗ MySQL JDBC Driver NOT found!</p>");
        out.println("<p>Add mysql-connector-java-8.x.jar to WEB-INF/lib</p>");
    }

    out.println("<h2>2. Testing Database Connection</h2>");
    
    // Try different connection strings
    String[] testUrls = {
        "jdbc:mysql://localhost:3306/hotel_management?allowPublicKeyRetrieval=true&useSSL=false&serverTimezone=UTC",
        "jdbc:mysql://localhost:3306/hotel?allowPublicKeyRetrieval=true&useSSL=false&serverTimezone=UTC",
        "jdbc:mysql://localhost:3306/hotel_management?useSSL=false",
        "jdbc:mysql://localhost:3306/test?allowPublicKeyRetrieval=true&useSSL=false"
    };
    
    String username = "root";
    String password = ""; // CHANGE THIS TO YOUR ACTUAL PASSWORD
    
    boolean connected = false;
    
    for (int i = 0; i < testUrls.length; i++) {
        out.println("<p><strong>Testing URL " + (i+1) + ":</strong><br><code>" + testUrls[i] + "</code></p>");
        try {
            Connection conn = DriverManager.getConnection(testUrls[i], username, password);
            out.println("<p class='pass'>✓ CONNECTION SUCCESSFUL!</p>");
            out.println("<p>Database: " + conn.getMetaData().getDatabaseProductName() + "</p>");
            conn.close();
            connected = true;
            break;
        } catch (SQLException e) {
            out.println("<p class='fail'>✗ Failed: " + e.getMessage() + "</p>");
        }
    }
    
    if (!connected) {
        out.println("<h2 class='fail'>❌ Could not connect to any database!</h2>");
        out.println("<h3>Possible Solutions:</h3>");
        out.println("<ul>");
        out.println("<li>Make sure MySQL is running</li>");
        out.println("<li>Check your username (default: root)</li>");
        out.println("<li>Check your password</li>");
        out.println("<li>Create the database: <code>CREATE DATABASE hotel_management;</code></li>");
        out.println("<li>Add ?allowPublicKeyRetrieval=true&useSSL=false to URL</li>");
        out.println("</ul>");
    }
%>
</body>
</html>