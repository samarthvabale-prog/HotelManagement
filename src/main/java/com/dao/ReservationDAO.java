package com.dao;

import com.model.Reservation;
import com.util.DBConnection;
import java.sql.*;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ReservationDAO {
    
    // ========== CREATE ==========
    public boolean addReservation(Reservation r) {
        String sql = "INSERT INTO reservations (customerName, roomNumber, checkIn, checkOut, totalAmount) VALUES (?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, r.getCustomerName());
            pstmt.setString(2, r.getRoomNumber());
            pstmt.setDate(3, r.getCheckIn());
            pstmt.setDate(4, r.getCheckOut());
            pstmt.setBigDecimal(5, r.getTotalAmount());
            
            int rowsAffected = pstmt.executeUpdate();
            System.out.println("✅ Reservation added successfully, rows affected: " + rowsAffected);
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.err.println("❌ Error in addReservation: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // ========== READ - Get All ==========
    public List<Reservation> getAllReservations() {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT * FROM reservations ORDER BY reservationID DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Reservation r = new Reservation();
                r.setReservationID(rs.getInt("reservationID"));
                r.setCustomerName(rs.getString("customerName"));
                r.setRoomNumber(rs.getString("roomNumber"));
                r.setCheckIn(rs.getDate("checkIn"));
                r.setCheckOut(rs.getDate("checkOut"));
                r.setTotalAmount(rs.getBigDecimal("totalAmount"));
                list.add(r);
            }
            
            System.out.println("✅ Retrieved " + list.size() + " reservations");
            
        } catch (SQLException e) {
            System.err.println("❌ Error in getAllReservations: " + e.getMessage());
            e.printStackTrace();
        }
        
        return list;
    }
    
    // ========== READ - Get By ID ==========
    public Reservation getReservationById(int id) {
        String sql = "SELECT * FROM reservations WHERE reservationID = ?";
        Reservation reservation = null;
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                reservation = new Reservation();
                reservation.setReservationID(rs.getInt("reservationID"));
                reservation.setCustomerName(rs.getString("customerName"));
                reservation.setRoomNumber(rs.getString("roomNumber"));
                reservation.setCheckIn(rs.getDate("checkIn"));
                reservation.setCheckOut(rs.getDate("checkOut"));
                reservation.setTotalAmount(rs.getBigDecimal("totalAmount"));
                System.out.println("✅ Found reservation with ID: " + id);
            } else {
                System.out.println("⚠️ No reservation found with ID: " + id);
            }
            
        } catch (SQLException e) {
            System.err.println("❌ Error in getReservationById: " + e.getMessage());
            e.printStackTrace();
        }
        
        return reservation;
    }
    
    // ========== READ - Get By Date Range (For Reports) ==========
    public List<Reservation> getReservationsByDateRange(Date fromDate, Date toDate) {
        List<Reservation> reservations = new ArrayList<>();
        String sql = "SELECT * FROM reservations WHERE checkIn BETWEEN ? AND ? ORDER BY checkIn DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDate(1, fromDate);
            pstmt.setDate(2, toDate);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Reservation r = new Reservation();
                r.setReservationID(rs.getInt("reservationID"));
                r.setCustomerName(rs.getString("customerName"));
                r.setRoomNumber(rs.getString("roomNumber"));
                r.setCheckIn(rs.getDate("checkIn"));
                r.setCheckOut(rs.getDate("checkOut"));
                r.setTotalAmount(rs.getBigDecimal("totalAmount"));
                reservations.add(r);
            }
            
            System.out.println("✅ Found " + reservations.size() + " reservations between " + fromDate + " and " + toDate);
            
        } catch (SQLException e) {
            System.err.println("❌ Error in getReservationsByDateRange: " + e.getMessage());
            e.printStackTrace();
        }
        
        return reservations;
    }
    
    // ========== UPDATE ==========
    public boolean updateReservation(Reservation r) {
        String sql = "UPDATE reservations SET customerName=?, roomNumber=?, checkIn=?, checkOut=?, totalAmount=? WHERE reservationID=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, r.getCustomerName());
            pstmt.setString(2, r.getRoomNumber());
            pstmt.setDate(3, r.getCheckIn());
            pstmt.setDate(4, r.getCheckOut());
            pstmt.setBigDecimal(5, r.getTotalAmount());
            pstmt.setInt(6, r.getReservationID());
            
            int rowsAffected = pstmt.executeUpdate();
            System.out.println("✅ Reservation updated successfully, rows affected: " + rowsAffected);
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.err.println("❌ Error in updateReservation: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // ========== DELETE ==========
    public boolean deleteReservation(int id) {
        String sql = "DELETE FROM reservations WHERE reservationID = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            int rowsAffected = pstmt.executeUpdate();
            System.out.println("✅ Reservation deleted successfully, rows affected: " + rowsAffected);
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.err.println("❌ Error in deleteReservation: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // ========== REPORTS & ANALYTICS ==========
    
    // Get total revenue for a date range
    public BigDecimal getTotalRevenue(Date fromDate, Date toDate) {
        String sql = "SELECT COALESCE(SUM(totalAmount), 0) as total FROM reservations WHERE checkIn BETWEEN ? AND ?";
        BigDecimal total = BigDecimal.ZERO;
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDate(1, fromDate);
            pstmt.setDate(2, toDate);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                total = rs.getBigDecimal("total");
                if (total == null) {
                    total = BigDecimal.ZERO;
                }
            }
            
            System.out.println("✅ Total revenue between " + fromDate + " and " + toDate + ": ₹" + total);
            
        } catch (SQLException e) {
            System.err.println("❌ Error in getTotalRevenue: " + e.getMessage());
            e.printStackTrace();
        }
        
        return total;
    }
    
    // Get most booked rooms
    public List<Map<String, Object>> getMostBookedRooms() {
        List<Map<String, Object>> roomStats = new ArrayList<>();
        String sql = "SELECT roomNumber, COUNT(*) as bookingCount FROM reservations GROUP BY roomNumber ORDER BY bookingCount DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("roomNumber", rs.getString("roomNumber"));
                row.put("bookingCount", rs.getInt("bookingCount"));
                roomStats.add(row);
            }
            
            System.out.println("✅ Retrieved stats for " + roomStats.size() + " rooms");
            
        } catch (SQLException e) {
            System.err.println("❌ Error in getMostBookedRooms: " + e.getMessage());
            e.printStackTrace();
        }
        
        return roomStats;
    }
    
    // Get next available reservation ID
    public int getNextReservationId() {
        String sql = "SELECT COALESCE(MAX(reservationID), 0) + 1 FROM reservations";
        int nextId = 1;
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                nextId = rs.getInt(1);
            }
            
            System.out.println("✅ Next available reservation ID: " + nextId);
            
        } catch (SQLException e) {
            System.err.println("❌ Error in getNextReservationId: " + e.getMessage());
            e.printStackTrace();
        }
        
        return nextId;
    }
    
    // Get count of all reservations
    public int getReservationCount() {
        String sql = "SELECT COUNT(*) FROM reservations";
        int count = 0;
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                count = rs.getInt(1);
            }
            
        } catch (SQLException e) {
            System.err.println("❌ Error in getReservationCount: " + e.getMessage());
            e.printStackTrace();
        }
        
        return count;
    }
}