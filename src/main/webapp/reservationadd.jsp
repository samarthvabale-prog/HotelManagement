<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.ReservationDAO" %>

<%
    ReservationDAO dao = new ReservationDAO();
    int nextId = dao.getNextReservationId();
    String msg = (String) request.getAttribute("message");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Reservation | New Booking</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Inter', sans-serif;
    min-height: 100vh;
    background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 50%, #0f172a 100%);
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 30px;
    position: relative;
}

body::before {
    content: '';
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-image: url('https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1600&auto=format&fit=crop');
    background-size: cover;
    background-position: center;
    opacity: 0.1;
    z-index: -1;
}

.container {
    width: 100%;
    max-width: 1000px;
    display: flex;
    border-radius: 32px;
    overflow: hidden;
    backdrop-filter: blur(2px);
    box-shadow: 0 30px 60px rgba(0, 0, 0, 0.4);
}

.left {
    width: 38%;
    background: linear-gradient(135deg, rgba(251, 191, 36, 0.15), rgba(245, 158, 11, 0.08));
    backdrop-filter: blur(20px);
    padding: 50px 35px;
    border-right: 1px solid rgba(255, 255, 255, 0.1);
}

.left h1 {
    font-size: 32px;
    font-weight: 800;
    margin-bottom: 18px;
    background: linear-gradient(135deg, #ffffff, #fbbf24);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

.left p {
    font-size: 14px;
    line-height: 1.8;
    color: #94a3b8;
    margin-bottom: 30px;
}

.home-btn {
    display: inline-flex;
    align-items: center;
    gap: 10px;
    margin-top: 40px;
    text-decoration: none;
    color: #ffffff;
    background: rgba(255, 255, 255, 0.08);
    padding: 12px 24px;
    border-radius: 40px;
    font-size: 14px;
    font-weight: 500;
    transition: all 0.3s;
    border: 1px solid rgba(255, 255, 255, 0.1);
}

.home-btn:hover {
    background: rgba(251, 191, 36, 0.2);
    border-color: rgba(251, 191, 36, 0.4);
    transform: translateX(-5px);
}

.right {
    width: 62%;
    background: rgba(255, 255, 255, 0.04);
    backdrop-filter: blur(20px);
    padding: 45px 40px;
}

.right h2 {
    font-size: 28px;
    font-weight: 700;
    color: #ffffff;
    margin-bottom: 8px;
}

.subtitle {
    color: #94a3b8;
    font-size: 13px;
    margin-bottom: 30px;
    padding-bottom: 20px;
    border-bottom: 1px solid rgba(255, 255, 255, 0.08);
}

.next-id-box {
    background: rgba(251, 191, 36, 0.1);
    border: 1px solid rgba(251, 191, 36, 0.2);
    border-radius: 20px;
    padding: 16px 20px;
    margin-bottom: 25px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.next-id-label {
    font-weight: 600;
    font-size: 13px;
    color: #cbd5e1;
    display: flex;
    align-items: center;
    gap: 8px;
}

.next-id-value {
    font-size: 28px;
    font-weight: 800;
    background: linear-gradient(135deg, #fbbf24, #f59e0b);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    letter-spacing: 1px;
}

.msg-ok, .msg-err {
    padding: 14px 18px;
    border-radius: 16px;
    margin-bottom: 20px;
    font-size: 13px;
    display: flex;
    align-items: center;
    gap: 10px;
}

.msg-ok {
    background: rgba(34, 197, 94, 0.12);
    border: 1px solid rgba(34, 197, 94, 0.3);
    color: #86efac;
}

.msg-err {
    background: rgba(239, 68, 68, 0.12);
    border: 1px solid rgba(239, 68, 68, 0.3);
    color: #fca5a5;
}

.form-group {
    margin-bottom: 20px;
}

label {
    display: block;
    margin-bottom: 8px;
    font-size: 12px;
    font-weight: 600;
    color: #cbd5e1;
    letter-spacing: 0.5px;
    display: flex;
    align-items: center;
    gap: 8px;
}

input {
    width: 100%;
    padding: 14px 18px;
    background: rgba(255, 255, 255, 0.06);
    border: 1px solid rgba(255, 255, 255, 0.12);
    border-radius: 16px;
    font-size: 14px;
    color: #ffffff;
    font-family: 'Inter', sans-serif;
    transition: all 0.3s;
}

input:focus {
    outline: none;
    border-color: #fbbf24;
    background: rgba(255, 255, 255, 0.1);
    box-shadow: 0 0 0 3px rgba(251, 191, 36, 0.1);
}

button {
    width: 100%;
    padding: 16px;
    background: linear-gradient(135deg, #fbbf24, #f59e0b);
    border: none;
    border-radius: 16px;
    font-size: 15px;
    font-weight: 700;
    color: #0f172a;
    cursor: pointer;
    transition: all 0.3s;
    margin-top: 15px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
}

button:hover {
    transform: translateY(-2px);
    box-shadow: 0 15px 30px rgba(251, 191, 36, 0.25);
    filter: brightness(1.05);
}

@media (max-width: 850px) {
    .container {
        flex-direction: column;
        border-radius: 28px;
    }
    
    .left, .right {
        width: 100%;
    }
    
    .left {
        text-align: center;
        border-right: none;
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    }
    
    .home-btn {
        margin-top: 25px;
    }
    
    .right {
        padding: 35px 25px;
    }
}
</style>
</head>

<body>
<div class="container">
    <div class="left">
        <h1><i class="fas fa-hotel"></i> Luxury Booking</h1>
        <p>Manage customer reservations quickly and efficiently with our modern hotel management system.</p>
        <a href="index.jsp" class="home-btn"><i class="fas fa-arrow-left"></i> Back to Home</a>
    </div>

    <div class="right">
        <h2>Add Reservation</h2>
        <div class="subtitle">Fill in the customer and booking details below</div>

        <div class="next-id-box">
            <span class="next-id-label"><i class="fas fa-key"></i> Next Available ID</span>
            <span class="next-id-value"><%= nextId %></span>
        </div>

        <% if(msg != null) { boolean ok = msg.toLowerCase().contains("successfully"); %>
            <div class="<%= ok ? "msg-ok" : "msg-err" %>">
                <i class="<%= ok ? "fas fa-check-circle" : "fas fa-exclamation-triangle" %>"></i>
                <%= msg %>
            </div>
        <% } %>

        <!-- FIXED FORM - NO ID FIELD -->
        <form method="post" action="AddReservationServlet">
            <div class="form-group">
                <label><i class="fas fa-user"></i> Customer Name</label>
                <input type="text" name="customerName" placeholder="Enter full name" required>
            </div>

            <div class="form-group">
                <label><i class="fas fa-door-open"></i> Room Number</label>
                <input type="text" name="roomNumber" placeholder="Example: 204" required>
            </div>

            <div class="form-group">
                <label><i class="fas fa-calendar-check"></i> Check-In Date</label>
                <input type="date" name="checkIn" required>
            </div>

            <div class="form-group">
                <label><i class="fas fa-calendar-times"></i> Check-Out Date</label>
                <input type="date" name="checkOut" required>
            </div>

            <div class="form-group">
                <label><i class="fas fa-rupee-sign"></i> Total Amount</label>
                <input type="number" step="0.01" name="totalAmount" placeholder="Enter amount" required>
            </div>

            <button type="submit">
                <i class="fas fa-check-circle"></i> Confirm Reservation
            </button>
        </form>
    </div>
</div>
</body>
</html>