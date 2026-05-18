<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Reservation, java.util.List, java.util.Map, java.math.BigDecimal" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Report Result | Analytics</title>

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
    background-image: url('https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1600&auto=format&fit=crop');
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
    letter-spacing: -0.5px;
}

.title h1 i {
    color: #fbbf24;
    margin-right: 10px;
}

.title p {
    color: #94a3b8;
    margin-top: 6px;
    font-size: 13px;
}

.back-top {
    text-decoration: none;
    background: rgba(255, 255, 255, 0.06);
    color: #ffffff;
    padding: 12px 22px;
    border-radius: 40px;
    transition: all 0.3s;
    font-size: 14px;
    font-weight: 500;
    display: flex;
    align-items: center;
    gap: 8px;
    border: 1px solid rgba(255, 255, 255, 0.1);
}

.back-top:hover {
    background: rgba(251, 191, 36, 0.15);
    border-color: rgba(251, 191, 36, 0.3);
    transform: translateX(-3px);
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
    padding: 40px;
}

.section-title {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 30px;
    flex-wrap: wrap;
    gap: 15px;
}

.section-title h2 {
    font-size: 24px;
    font-weight: 700;
    display: flex;
    align-items: center;
    gap: 10px;
}

.badge {
    background: rgba(251, 191, 36, 0.15);
    color: #fbbf24;
    padding: 8px 18px;
    border-radius: 40px;
    font-size: 13px;
    font-weight: 500;
    border: 1px solid rgba(251, 191, 36, 0.2);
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
    background: rgba(251, 191, 36, 0.12);
    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
}

th {
    padding: 18px 16px;
    text-align: left;
    font-size: 13px;
    font-weight: 700;
    color: #fbbf24;
    letter-spacing: 0.5px;
}

tbody tr {
    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
    transition: all 0.3s;
}

tbody tr:hover {
    background: rgba(255, 255, 255, 0.04);
}

td {
    padding: 16px;
    font-size: 14px;
    color: #e2e8f0;
}

.revenue-card {
    text-align: center;
    padding: 70px 40px;
    background: linear-gradient(135deg, rgba(251, 191, 36, 0.1), rgba(245, 158, 11, 0.05));
    border-radius: 28px;
    border: 1px solid rgba(251, 191, 36, 0.2);
}

.revenue-title {
    font-size: 14px;
    text-transform: uppercase;
    letter-spacing: 3px;
    color: #94a3b8;
    margin-bottom: 20px;
}

.revenue-amount {
    font-size: 72px;
    font-weight: 800;
    background: linear-gradient(135deg, #fbbf24, #f59e0b);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    margin: 20px 0;
}

.revenue-period {
    color: #94a3b8;
    font-size: 14px;
}

.error {
    background: rgba(239, 68, 68, 0.12);
    border: 1px solid rgba(239, 68, 68, 0.3);
    color: #fca5a5;
    padding: 20px;
    border-radius: 20px;
    text-align: center;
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

.empty h3 {
    font-size: 22px;
    margin-bottom: 10px;
}

.bottom-btn {
    display: inline-flex;
    align-items: center;
    gap: 10px;
    margin-top: 35px;
    text-decoration: none;
    background: rgba(255, 255, 255, 0.06);
    color: #ffffff;
    padding: 14px 28px;
    border-radius: 40px;
    transition: all 0.3s;
    font-size: 14px;
    font-weight: 500;
    border: 1px solid rgba(255, 255, 255, 0.1);
}

.bottom-btn:hover {
    background: rgba(251, 191, 36, 0.15);
    border-color: rgba(251, 191, 36, 0.3);
    transform: translateY(-2px);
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
    
    .revenue-amount {
        font-size: 48px;
    }
    
    .section-title {
        flex-direction: column;
        align-items: flex-start;
    }
}
</style>
</head>

<body>
<header>
    <div class="title">
        <h1><i class="fas fa-chart-line"></i> Report Results</h1>
        <p>View hotel analytics and reservation insights</p>
    </div>
    <a href="report_form.jsp" class="back-top"><i class="fas fa-arrow-left"></i> Back to Reports</a>
</header>

<div class="wrapper">
    <div class="card">
        <%
            String reportType = (String) request.getAttribute("reportType");
            String errorMsg = (String) request.getAttribute("error");

            if(errorMsg != null) {
        %>
        <div class="error">
            <i class="fas fa-exclamation-triangle"></i><br>
            <strong>Error:</strong> <%= errorMsg %>
        </div>
        <%
            }
            else if("dateRange".equals(reportType)) {
                List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
        %>
        <div class="section-title">
            <h2><i class="fas fa-calendar-week"></i> Reservations Report</h2>
            <div class="badge"><i class="fas fa-calendar-alt"></i> <%= request.getAttribute("fromDate") %> → <%= request.getAttribute("toDate") %></div>
        </div>
        <%
            if(reservations == null || reservations.isEmpty()) {
        %>
        <div class="empty">
            <i class="fas fa-inbox"></i>
            <h3>No Reservations Found</h3>
            <p>No reservation records available for the selected date range.</p>
        </div>
        <%
            } else {
        %>
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Customer</th>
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
        <%
            } else if("mostBooked".equals(reportType)) {
                List<Map<String,Object>> rooms = (List<Map<String,Object>>) request.getAttribute("roomStats");
        %>
        <div class="section-title">
            <h2><i class="fas fa-trophy"></i> Most Frequently Booked Rooms</h2>
            <div class="badge"><i class="fas fa-fire"></i> Popular Rooms</div>
        </div>
        <%
            if(rooms == null || rooms.isEmpty()) {
        %>
        <div class="empty">
            <i class="fas fa-chart-simple"></i>
            <h3>No Booking Data Available</h3>
        </div>
        <%
            } else {
        %>
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Rank</th>
                        <th>Room Number</th>
                        <th>Total Bookings</th>
                    </tr>
                </thead>
                <tbody>
                    <% int rank = 1; for(Map<String,Object> row : rooms) { %>
                    <tr>
                        <td><i class="fas fa-medal"></i> #<%= rank++ %></td>
                        <td><strong>🏨 Room <%= row.get("roomNumber") %></strong></td>
                        <td><span style="background: rgba(251,191,36,0.15); padding: 4px 12px; border-radius: 20px;"><%= row.get("bookingCount") %> Bookings</span></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% } %>
        <%
            } else if("revenue".equals(reportType)) {
                BigDecimal revenue = (BigDecimal) request.getAttribute("revenue");
        %>
        <div class="revenue-card">
            <div class="revenue-title"><i class="fas fa-chart-line"></i> TOTAL REVENUE GENERATED</div>
            <div class="revenue-amount">₹ <%= revenue != null ? revenue : "0.00" %></div>
            <div class="revenue-period"><i class="fas fa-calendar-alt"></i> <%= request.getAttribute("fromDate") %> → <%= request.getAttribute("toDate") %></div>
        </div>
        <% } %>
        
        <a href="report_form.jsp" class="bottom-btn"><i class="fas fa-chart-simple"></i> Run Another Report</a>
    </div>
</div>
</body>
</html>