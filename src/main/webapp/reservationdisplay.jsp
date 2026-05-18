<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Reservation, java.util.List" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Reservations | All Bookings</title>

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
    color: #ffffff;
}

body::before {
    content: '';
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-image: url('https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?q=80&w=1600&auto=format&fit=crop');
    background-size: cover;
    background-position: center;
    opacity: 0.1;
    z-index: -1;
}

header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 30px 50px;
    background: rgba(0, 0, 0, 0.3);
    backdrop-filter: blur(10px);
    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
}

.title h1 {
    font-size: 28px;
    font-weight: 800;
}

.title h1 i {
    color: #3b82f6;
    margin-right: 10px;
}

.title p {
    color: #94a3b8;
    margin-top: 6px;
    font-size: 13px;
}

.home-btn {
    text-decoration: none;
    background: rgba(255, 255, 255, 0.06);
    color: #ffffff;
    padding: 12px 22px;
    border-radius: 40px;
    transition: all 0.3s;
    font-size: 14px;
    display: flex;
    align-items: center;
    gap: 8px;
    border: 1px solid rgba(255, 255, 255, 0.1);
}

.home-btn:hover {
    background: rgba(251, 191, 36, 0.15);
    border-color: rgba(251, 191, 36, 0.3);
}

.wrapper {
    max-width: 1300px;
    margin: 40px auto;
    padding: 0 40px 60px 40px;
}

.card {
    background: rgba(255, 255, 255, 0.04);
    backdrop-filter: blur(12px);
    border: 1px solid rgba(255, 255, 255, 0.08);
    border-radius: 28px;
    padding: 35px;
}

.top-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 30px;
    flex-wrap: wrap;
    gap: 15px;
}

.top-bar h2 {
    font-size: 24px;
    font-weight: 700;
    display: flex;
    align-items: center;
    gap: 10px;
}

.count {
    background: rgba(59, 130, 246, 0.12);
    color: #93c5fd;
    padding: 8px 18px;
    border-radius: 40px;
    font-size: 13px;
    border: 1px solid rgba(59, 130, 246, 0.2);
}

.table-container {
    overflow-x: auto;
    border-radius: 20px;
}

table {
    width: 100%;
    border-collapse: collapse;
}

thead {
    background: rgba(59, 130, 246, 0.1);
    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
}

th {
    padding: 18px 16px;
    text-align: left;
    font-size: 13px;
    font-weight: 700;
    color: #93c5fd;
}

tbody tr {
    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
    transition: all 0.3s;
}

tbody tr:hover {
    background: rgba(59, 130, 246, 0.05);
}

td {
    padding: 16px;
    font-size: 14px;
    color: #e2e8f0;
}

.empty {
    text-align: center;
    padding: 70px 20px;
}

.empty i {
    font-size: 60px;
    color: #475569;
    margin-bottom: 20px;
}

@media (max-width: 768px) {
    header {
        flex-direction: column;
        gap: 20px;
        text-align: center;
        padding: 25px 20px;
    }
    
    .wrapper {
        padding: 0 20px 40px 20px;
    }
    
    .card {
        padding: 25px;
    }
    
    .top-bar {
        flex-direction: column;
        align-items: flex-start;
    }
}
</style>
</head>

<body>
<header>
    <div class="title">
        <h1><i class="fas fa-calendar-alt"></i> View Reservations</h1>
        <p>Monitor all customer bookings and occupancy</p>
    </div>
    <a href="index.jsp" class="home-btn"><i class="fas fa-arrow-left"></i> Back to Home</a>
</header>

<div class="wrapper">
    <div class="card">
        <%
            List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
            if(reservations == null || reservations.isEmpty()) {
        %>
        <div class="empty">
            <i class="fas fa-inbox"></i>
            <h3>No Reservations Found</h3>
            <p>There are currently no reservations available in the system.</p>
        </div>
        <%
            } else {
        %>
        <div class="top-bar">
            <h2><i class="fas fa-list"></i> All Reservations</h2>
            <div class="count"><i class="fas fa-chart-simple"></i> <%= reservations.size() %> Reservation(s)</div>
        </div>
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Reservation ID</th>
                        <th>Customer Name</th>
                        <th>Room</th>
                        <th>Check-In</th>
                        <th>Check-Out</th>
                        <th>Amount</th>
                    </tr>
                </thead>
                <tbody>
                    <% for(Reservation r : reservations) { %>
                    <tr>
                        <td><strong>#<%= r.getReservationID() %></strong></td>
                        <td><%= r.getCustomerName() %></td>
                        <td>🏨 Room <%= r.getRoomNumber() %></td>
                        <td><%= r.getCheckIn() %></td>
                        <td><%= r.getCheckOut() %></td>
                        <td style="color: #fbbf24; font-weight: 600;">₹ <%= r.getTotalAmount() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% } %>
    </div>
</div>
</body>
</html>