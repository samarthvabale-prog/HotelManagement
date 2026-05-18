<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Generate Report | Analytics</title>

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
    background-image: url('https://images.unsplash.com/photo-1522798514-97ceb8c4f1c8?q=80&w=1600&auto=format&fit=crop');
    background-size: cover;
    background-position: center;
    opacity: 0.12;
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

/* Left Side */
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

.features div {
    margin-bottom: 14px;
    font-size: 14px;
    color: #cbd5e1;
    display: flex;
    align-items: center;
    gap: 10px;
}

.features i {
    color: #fbbf24;
    width: 20px;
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

/* Right Side */
.right {
    width: 62%;
    background: rgba(255, 255, 255, 0.04);
    backdrop-filter: blur(20px);
    padding: 50px 45px;
}

.right h2 {
    font-size: 28px;
    font-weight: 700;
    color: #ffffff;
    margin-bottom: 8px;
}

.subtitle {
    color: #94a3b8;
    font-size: 14px;
    margin-bottom: 35px;
    padding-bottom: 20px;
    border-bottom: 1px solid rgba(255, 255, 255, 0.08);
}

.form-group {
    margin-bottom: 24px;
}

label {
    display: block;
    margin-bottom: 10px;
    font-size: 13px;
    font-weight: 600;
    color: #cbd5e1;
    letter-spacing: 0.5px;
}

select, input[type="date"] {
    width: 100%;
    padding: 14px 18px;
    background: rgba(255, 255, 255, 0.06);
    border: 1px solid rgba(255, 255, 255, 0.12);
    border-radius: 16px;
    font-size: 14px;
    color: #ffffff;
    font-family: 'Inter', sans-serif;
    transition: all 0.3s;
    cursor: pointer;
}

select option {
    background: #1e293b;
}

select:focus, input:focus {
    outline: none;
    border-color: #fbbf24;
    background: rgba(255, 255, 255, 0.1);
    box-shadow: 0 0 0 3px rgba(251, 191, 36, 0.1);
}

#dateSection {
    display: none;
}

.date-group {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 18px;
}

button {
    width: 100%;
    padding: 16px;
    background: linear-gradient(135deg, #fbbf24, #f59e0b);
    border: none;
    border-radius: 16px;
    font-size: 16px;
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
    
    .features div {
        justify-content: center;
    }
    
    .home-btn {
        margin-top: 25px;
    }
    
    .right {
        padding: 40px 30px;
    }
    
    .date-group {
        grid-template-columns: 1fr;
    }
}
</style>

<script>
function toggleDates() {
    var type = document.getElementById("reportType").value;
    var show = type === "dateRange" || type === "revenue";
    document.getElementById("dateSection").style.display = show ? "block" : "none";
}
</script>
</head>

<body>
<div class="container">
    <div class="left">
        <h1><i class="fas fa-chart-pie"></i> Hotel Reports</h1>
        <p>Generate smart reports and analyze reservation performance instantly with advanced analytics.</p>
        <div class="features">
            <div><i class="fas fa-check-circle"></i> Reservation Date Reports</div>
            <div><i class="fas fa-check-circle"></i> Revenue Analytics</div>
            <div><i class="fas fa-check-circle"></i> Room Booking Statistics</div>
        </div>
        <a href="index.jsp" class="home-btn"><i class="fas fa-arrow-left"></i> Back to Home</a>
    </div>

    <div class="right">
        <h2>Generate Report</h2>
        <div class="subtitle">Select the report type and required details</div>

        <form method="post" action="ReportCriteriaServlet">
            <div class="form-group">
                <label><i class="fas fa-chart-simple"></i> Report Type</label>
                <select name="reportType" id="reportType" onchange="toggleDates()" required>
                    <option value="">-- Select a report --</option>
                    <option value="dateRange">📅 Reservations in a Date Range</option>
                    <option value="mostBooked">🏆 Most Frequently Booked Rooms</option>
                    <option value="revenue">💰 Total Revenue Over a Period</option>
                </select>
            </div>

            <div id="dateSection">
                <div class="date-group">
                    <div class="form-group">
                        <label><i class="fas fa-calendar-alt"></i> From Date</label>
                        <input type="date" name="fromDate">
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-calendar-check"></i> To Date</label>
                        <input type="date" name="toDate">
                    </div>
                </div>
            </div>

            <button type="submit">
                <i class="fas fa-chart-line"></i> Generate Report
            </button>
        </form>
    </div>
</div>
</body>
</html>