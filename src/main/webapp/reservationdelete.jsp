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
<title>Cancel Reservation | Delete Booking</title>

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
    max-width: 1000px;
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
    color: #ef4444;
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
.search-card, .details-card {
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

input[readonly] {
    background: rgba(255, 255, 255, 0.02);
    color: #94a3b8;
    cursor: not-allowed;
}

.btn-primary, .btn-danger, .btn-secondary {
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

.btn-danger {
    background: linear-gradient(135deg, #ef4444, #dc2626);
    color: white;
    width: 100%;
}

.btn-danger:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 20px rgba(239, 68, 68, 0.25);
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

/* Details Card */
.details-card {
    border: 1px solid rgba(239, 68, 68, 0.2);
}

.details-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
    margin-bottom: 30px;
}

.detail-item {
    background: rgba(255, 255, 255, 0.03);
    padding: 15px;
    border-radius: 16px;
}

.detail-label {
    font-size: 12px;
    color: #94a3b8;
    margin-bottom: 8px;
    display: flex;
    align-items: center;
    gap: 6px;
}

.detail-value {
    font-size: 18px;
    font-weight: 600;
    color: #ffffff;
}

.warning-box {
    background: rgba(239, 68, 68, 0.1);
    border: 1px solid rgba(239, 68, 68, 0.3);
    border-radius: 16px;
    padding: 20px;
    margin-bottom: 25px;
    text-align: center;
}

.warning-box i {
    font-size: 48px;
    color: #ef4444;
    margin-bottom: 10px;
}

.warning-box p {
    color: #fca5a5;
    font-size: 14px;
}

.button-group {
    display: flex;
    gap: 15px;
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
    
    .details-grid {
        grid-template-columns: 1fr;
    }
    
    .button-group {
        flex-direction: column;
    }
}
</style>
</head>

<body>

<div class="container">
    <!-- Header -->
    <div class="header">
        <h1><i class="fas fa-trash-alt"></i> Cancel Reservation</h1>
        <a href="index.jsp" class="home-btn"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
    </div>

    <!-- Search Section -->
    <div class="search-card">
        <div class="section-title">
            <i class="fas fa-search"></i>
            <span>Step 1: Find Reservation to Cancel</span>
        </div>
        
        <form method="get" action="DeleteReservationServlet">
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
        <div class="msg-<%= message.contains("success") ? "success" : (message.contains("not found") || message.contains("deleted") ? "error" : "info") %>">
            <i class="fas fa-<%= message.contains("success") ? "check-circle" : (message.contains("not found") || message.contains("deleted") ? "exclamation-triangle" : "info-circle") %>"></i>
            <%= message %>
        </div>
    <% } %>

    <!-- Reservation Details - Shows only when reservation is found and NOT deleted -->
    <% if (reservation != null && message == null || (reservation != null && message != null && !message.contains("successfully"))) { %>
    <div class="details-card">
        <div class="section-title">
            <i class="fas fa-info-circle"></i>
            <span>Step 2: Review Reservation Details</span>
        </div>
        
        <div class="details-grid">
            <div class="detail-item">
                <div class="detail-label"><i class="fas fa-hashtag"></i> Reservation ID</div>
                <div class="detail-value">#<%= reservation.getReservationID() %></div>
            </div>
            
            <div class="detail-item">
                <div class="detail-label"><i class="fas fa-user"></i> Customer Name</div>
                <div class="detail-value"><%= reservation.getCustomerName() %></div>
            </div>
            
            <div class="detail-item">
                <div class="detail-label"><i class="fas fa-door-open"></i> Room Number</div>
                <div class="detail-value">Room <%= reservation.getRoomNumber() %></div>
            </div>
            
            <div class="detail-item">
                <div class="detail-label"><i class="fas fa-rupee-sign"></i> Total Amount</div>
                <div class="detail-value">₹ <%= reservation.getTotalAmount() %></div>
            </div>
            
            <div class="detail-item">
                <div class="detail-label"><i class="fas fa-calendar-check"></i> Check-In Date</div>
                <div class="detail-value"><%= reservation.getCheckIn() %></div>
            </div>
            
            <div class="detail-item">
                <div class="detail-label"><i class="fas fa-calendar-times"></i> Check-Out Date</div>
                <div class="detail-value"><%= reservation.getCheckOut() %></div>
            </div>
        </div>
        
        <div class="warning-box">
            <i class="fas fa-exclamation-triangle"></i>
            <p><strong>Warning:</strong> This action cannot be undone. The reservation will be permanently deleted from the system.</p>
        </div>
        
        <form method="post" action="DeleteReservationServlet" onsubmit="return confirm('Are you sure you want to cancel this reservation? This action cannot be undone!');">
            <input type="hidden" name="reservationID" value="<%= reservation.getReservationID() %>">
            <button type="submit" class="btn-danger">
                <i class="fas fa-trash-alt"></i> Confirm Cancel Reservation
            </button>
        </form>
    </div>
    <% } %>
</div>

</body>
</html>