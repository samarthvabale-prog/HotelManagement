package com.servlet;

import com.dao.ReservationDAO;
import com.model.Reservation;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;

@WebServlet("/UpdateReservationServlet")
public class UpdateReservationServlet extends HttpServlet {

    private final ReservationDAO dao = new ReservationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        
        String idParam = req.getParameter("id");
        
        if (idParam != null && !idParam.trim().isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);
                Reservation reservation = dao.getReservationById(id);
                
                if (reservation != null) {
                    req.setAttribute("reservation", reservation);
                    req.setAttribute("message", "Reservation found! You can now update.");
                } else {
                    req.setAttribute("message", "Reservation with ID " + id + " not found!");
                }
            } catch (NumberFormatException e) {
                req.setAttribute("message", "Invalid Reservation ID! Please enter a number.");
            }
        }
        
        req.getRequestDispatcher("reservationupdate.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        
        try {
            // Get parameters from form
            int id = Integer.parseInt(req.getParameter("reservationID"));
            String customerName = req.getParameter("customerName").trim();
            String roomNumber = req.getParameter("roomNumber").trim();
            Date checkIn = Date.valueOf(req.getParameter("checkIn"));
            Date checkOut = Date.valueOf(req.getParameter("checkOut"));
            BigDecimal totalAmount = new BigDecimal(req.getParameter("totalAmount"));
            
            // Validate dates
            if (checkOut.before(checkIn)) {
                req.setAttribute("message", "Check-out date must be after check-in date!");
                Reservation r = dao.getReservationById(id);
                req.setAttribute("reservation", r);
                req.getRequestDispatcher("reservationupdate.jsp").forward(req, res);
                return;
            }
            
            // Create reservation object
            Reservation reservation = new Reservation();
            reservation.setReservationID(id);
            reservation.setCustomerName(customerName);
            reservation.setRoomNumber(roomNumber);
            reservation.setCheckIn(checkIn);
            reservation.setCheckOut(checkOut);
            reservation.setTotalAmount(totalAmount);
            
            // Update in database
            boolean updated = dao.updateReservation(reservation);
            
            if (updated) {
                req.setAttribute("message", "✅ Reservation #" + id + " updated successfully!");
                // Fetch updated reservation to display in form
                req.setAttribute("reservation", dao.getReservationById(id));
            } else {
                req.setAttribute("message", "❌ Failed to update reservation!");
                req.setAttribute("reservation", reservation);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("message", "❌ Error: " + e.getMessage());
        }
        
        req.getRequestDispatcher("reservationupdate.jsp").forward(req, res);
    }
}