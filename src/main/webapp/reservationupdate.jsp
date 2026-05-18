<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Reservation, com.dao.ReservationDAO" %>

<%
    String message = (String) request.getAttribute("message");
    Reservation reservation = (Reservation) request.getAttribute("reservation");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Reservation | Edit Booking</title>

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
    padding: 40px;
    position: relative;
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

.container {
    max-width: 1200px;
    margin: 0 auto;
}

/* Header */
.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 40px;
    padding-bottom: 20px;
    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
}

.header h1 {
    font-size: 32px;
    font-weight: 800;
}

.header h1 i {
    color: #fbbf24;
    margin-right: 12px;
}

.home-btn {
    text-decoration: none;
    background: rgba(255, 255, 255, 0.08);
    color: #ffffff;
    padding: 12px 24px;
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

/* Search Card */
.search-card, .form-card {
    background: rgba(255, 255, 255, 0.04);
    backdrop-filter: blur(12px);
    border: 1px solid rgba(255, 255, 255, 0.08);
    border-radius: 28px;
    padding: 35px;
    margin-bottom: 30px;
}

.section-title {
    font-size: 22px;
    font-weight: 700;
    margin-bottom: 25px;
    display: flex;
    align-items: center;
    gap: 10px;
}

.section-title i {
    color: #fbbf24;
}

.search-box {
    display: flex;
    gap: 15px;
    align-items: flex-end;
}

.search-box .form-group {
    flex: 1;
    margin-bottom: 0;
}

.form-group {
    margin-bottom: 20px;
}

label {
    display: block;
    margin-bottom: 8px;
    font-size: 13px;
    font-weight: 600;
    color: #cbd5e1;
    display: flex;
    align-items: center;
    gap: 8px;
}

input, select {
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

input[readonly] {
    background: rgba(255, 255, 255, 0.02);
    color: #94a3b8;
}

.btn-primary, .btn-secondary, .btn-update {
    padding: 14px 28px;
    border: none;
    border-radius: 16px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s;
    display: inline-flex;
    align-items: center;
    gap: 8px;
}

.btn-primary {
    background: linear-gradient(135deg, #fbbf24, #f59e0b);
    color: #0f172a;
}

.btn-primary:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 20px rgba(251, 191, 36, 0.25);
}

.btn-secondary {
    background: rgba(255, 255, 255, 0.08);
    color: #ffffff;
    border: 1px solid rgba(255, 255, 255, 0.1);
    text-decoration: none;
}

.btn-secondary:hover {
    background: rgba(255, 255, 255, 0.15);
}

.btn-update {
    width: 100%;
    background: linear-gradient(135deg, #22c55e, #16a34a);
    color: white;
    margin-top: 10px;
}

.btn-update:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 20px rgba(34, 197, 94, 0.25);
}

.msg-success, .msg-error, .msg-info {
    padding: 14px 18px;
    border-radius: 16px;
    margin-bottom: 20px;
    font-size: 13px;
    display: flex;
    align-items: center;
    gap: 10px;
}

.msg-success {
    background: rgba(34, 197, 94, 0.12);
    border: 1px solid rgba(34, 197, 94, 0.3);
    color: #86efac;
}

.msg-error {
    background: rgba(239, 68, 68, 0.12);
    border: 1px solid rgba(239, 68, 68, 0.3);
    color: #fca5a5;
}

.msg-info {
    background: rgba(59, 130, 246, 0.12);
    border: 1px solid rgba(59, 130, 246, 0.3);
    color: #93c5fd;
}

.row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
}

@media (max-width: 768px) {
    body {
        padding: 20px;
    }
    
    .header {
        flex-direction: column;
        gap: 15px;
        text-align: center;
    }
    
    .search-box {
        flex-direction: column;
    }
    
    .row {
        grid-template-columns: 1fr;
    }
}
</style>
</head>

<body>

<div class="container">
    <!-- Header -->
    <div class="header">
        <h1><i class="fas fa-edit"></i> Update Reservation</h1>
        <a href="index.jsp" class="home-btn"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
    </div>

    <!-- Search Section -->
    <div class="search-card">
        <div class="section-title">
            <i class="fas fa-search"></i>
            <span>Step 1: Find Reservation</span>
        </div>
        
        <form method="get" action="UpdateReservationServlet">
            <div class="search-box">
                <div class="form-group">
                    <label><i class="fas fa-hashtag"></i> Enter Reservation ID</label>
                    <input type="number" name="id" placeholder="Example: 1, 2, 3..." required>
                </div>
                <button type="submit" class="btn-primary">
                    <i class="fas fa-search"></i> Fetch Details
                </button>
            </div>
        </form>
    </div>

    <!-- Display Message -->
    <% if (message != null) { %>
        <div class="msg-<%= message.contains("success") ? "success" : (message.contains("not found") ? "error" : "info") %>">
            <i class="fas fa-<%= message.contains("success") ? "check-circle" : (message.contains("not found") ? "exclamation-triangle" : "info-circle") %>"></i>
            <%= message %>
        </div>
    <% } %>

    <!-- Update Form - Shows only when reservation is found -->
    <% if (reservation != null) { %>
    <div class="form-card">
        <div class="section-title">
            <i class="fas fa-pen"></i>
            <span>Step 2: Update Reservation Details</span>
        </div>
        
        <form method="post" action="UpdateReservationServlet">
            <!-- Hidden field for ID -->
            <input type="hidden" name="reservationID" value="<%= reservation.getReservationID() %>">
            
            <div class="row">
                <div class="form-group">
                    <label><i class="fas fa-hashtag"></i> Reservation ID</label>
                    <input type="text" value="#<%= reservation.getReservationID() %>" readonly>
                </div>
                
                <div class="form-group">
                    <label><i class="fas fa-user"></i> Customer Name</label>
                    <input type="text" name="customerName" value="<%= reservation.getCustomerName() %>" required>
                </div>
            </div>
            
            <div class="row">
                <div class="form-group">
                    <label><i class="fas fa-door-open"></i> Room Number</label>
                    <input type="text" name="roomNumber" value="<%= reservation.getRoomNumber() %>" required>
                </div>
                
                <div class="form-group">
                    <label><i class="fas fa-rupee-sign"></i> Total Amount</label>
                    <input type="number" step="0.01" name="totalAmount" value="<%= reservation.getTotalAmount() %>" required>
                </div>
            </div>
            
            <div class="row">
                <div class="form-group">
                    <label><i class="fas fa-calendar-check"></i> Check-In Date</label>
                    <input type="date" name="checkIn" value="<%= reservation.getCheckIn() %>" required>
                </div>
                
                <div class="form-group">
                    <label><i class="fas fa-calendar-times"></i> Check-Out Date</label>
                    <input type="date" name="checkOut" value="<%= reservation.getCheckOut() %>" required>
                </div>
            </div>
            
            <button type="submit" class="btn-update">
                <i class="fas fa-save"></i> Update Reservation
            </button>
        </form>
    </div>
    <% } %>
</div>

</body>
</html>