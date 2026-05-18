<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hotel Management System | Luxury Stay</title>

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
    position: relative;
    overflow-x: hidden;
}

/* Animated Background */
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
    background-attachment: fixed;
    opacity: 0.15;
    z-index: -2;
}

body::after {
    content: '';
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: radial-gradient(circle at 20% 80%, rgba(245, 158, 11, 0.08), transparent 60%);
    z-index: -1;
}

/* Header */
.header {
    padding: 40px 60px 20px 60px;
    text-align: center;
    position: relative;
}

.logo h1 {
    font-size: 42px;
    font-weight: 800;
    background: linear-gradient(135deg, #ffffff, #fbbf24);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
    letter-spacing: -0.5px;
}

.logo p {
    margin-top: 12px;
    color: #94a3b8;
    font-size: 15px;
    font-weight: 500;
}

/* Container */
.container {
    max-width: 1280px;
    margin: 0 auto;
    padding: 20px 40px 60px 40px;
}

/* Section Title */
.section-title {
    margin: 40px 0 24px 0;
    font-size: 22px;
    font-weight: 700;
    letter-spacing: -0.3px;
    display: flex;
    align-items: center;
    gap: 12px;
}

.section-title::before {
    content: '';
    width: 40px;
    height: 3px;
    background: linear-gradient(90deg, #fbbf24, #f59e0b);
    border-radius: 3px;
}

/* Grid */
.grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 28px;
}

/* Glass Card */
.card {
    position: relative;
    text-decoration: none;
    padding: 32px 28px;
    border-radius: 28px;
    background: rgba(255, 255, 255, 0.04);
    backdrop-filter: blur(12px);
    border: 1px solid rgba(255, 255, 255, 0.08);
    transition: all 0.4s cubic-bezier(0.2, 0.9, 0.4, 1.1);
    overflow: hidden;
    display: block;
}

.card::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.05), transparent);
    transition: left 0.6s;
}

.card:hover::before {
    left: 100%;
}

.card:hover {
    transform: translateY(-8px);
    background: rgba(255, 255, 255, 0.08);
    border-color: rgba(251, 191, 36, 0.3);
    box-shadow: 0 25px 40px -15px rgba(0, 0, 0, 0.5);
}

/* Icon */
.icon {
    width: 70px;
    height: 70px;
    border-radius: 20px;
    background: linear-gradient(135deg, rgba(251, 191, 36, 0.2), rgba(245, 158, 11, 0.1));
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 32px;
    margin-bottom: 24px;
    border: 1px solid rgba(251, 191, 36, 0.2);
    transition: all 0.3s;
}

.card:hover .icon {
    background: linear-gradient(135deg, rgba(251, 191, 36, 0.35), rgba(245, 158, 11, 0.2));
    transform: scale(1.05);
}

.card h3 {
    font-size: 22px;
    font-weight: 700;
    margin-bottom: 12px;
    color: #ffffff;
    letter-spacing: -0.3px;
}

.card p {
    font-size: 14px;
    line-height: 1.6;
    color: #94a3b8;
}

/* Footer */
.footer {
    text-align: center;
    padding: 40px;
    border-top: 1px solid rgba(255, 255, 255, 0.05);
    margin-top: 40px;
    color: #64748b;
    font-size: 13px;
}

/* Responsive */
@media (max-width: 768px) {
    .header {
        padding: 30px 20px 10px 20px;
    }
    
    .logo h1 {
        font-size: 32px;
    }
    
    .container {
        padding: 20px 20px 40px 20px;
    }
    
    .section-title {
        font-size: 20px;
    }
    
    .card {
        padding: 24px 20px;
    }
}

@media (max-width: 480px) {
    .grid {
        gap: 20px;
    }
    
    .icon {
        width: 55px;
        height: 55px;
        font-size: 26px;
    }
    
    .card h3 {
        font-size: 20px;
    }
}
</style>
</head>
<body>

<div class="header">
    <div class="logo">
        <h1>🏨 HOTEL MANAGEMENT</h1>
        <p>Luxury reservation & booking management dashboard</p>
    </div>
</div>

<div class="container">
    <!-- RESERVATION SECTION -->
    <div class="section-title">Reservation Management</div>
    <div class="grid">
        <a class="card" href="reservationadd.jsp">
            <div class="icon"><i class="fas fa-plus-circle"></i></div>
            <h3>Add Reservation</h3>
            <p>Create a new booking and assign rooms for customers quickly.</p>
        </a>

        <a class="card" href="UpdateReservationServlet">
            <div class="icon"><i class="fas fa-edit"></i></div>
            <h3>Update Reservation</h3>
            <p>Edit customer booking details, dates, and room information.</p>
        </a>

        <a class="card" href="reservationdelete.jsp">
            <div class="icon"><i class="fas fa-trash-alt"></i></div>
            <h3>Cancel Reservation</h3>
            <p>Delete existing reservations and free room availability.</p>
        </a>

        <a class="card" href="DisplayReservationsServlet">
            <div class="icon"><i class="fas fa-calendar-alt"></i></div>
            <h3>View Reservations</h3>
            <p>Display all bookings, occupancy details, and customer records.</p>
        </a>
    </div>

    <!-- REPORT SECTION -->
    <div class="section-title">Reports & Analytics</div>
    <div class="grid">
        <a class="card" href="ReportCriteriaServlet">
            <div class="icon"><i class="fas fa-chart-line"></i></div>
            <h3>Generate Reports</h3>
            <p>Analyze revenue, room frequency, and booking history reports.</p>
        </a>
    </div>
</div>

<div class="footer">
    <i class="far fa-copyright"></i> 2026 Hotel Management System | Luxury Edition
</div>

</body>
</html>