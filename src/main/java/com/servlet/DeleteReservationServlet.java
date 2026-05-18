package com.servlet;

import com.dao.ReservationDAO;
import com.model.Reservation;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet("/DeleteReservationServlet")
public class DeleteReservationServlet extends HttpServlet {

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
                    req.setAttribute("message", "Reservation found! Review details before canceling.");
                } else {
                    req.setAttribute("message", "❌ Reservation with ID " + id + " not found!");
                }
            } catch (NumberFormatException e) {
                req.setAttribute("message", "❌ Invalid Reservation ID! Please enter a number.");
            }
        }
        
        req.getRequestDispatcher("reservationdelete.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        
        String idParam = req.getParameter("reservationID");
        
        if (idParam != null && !idParam.trim().isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);
                
                // First check if reservation exists
                Reservation reservation = dao.getReservationById(id);
                
                if (reservation != null) {
                    // Delete the reservation
                    boolean deleted = dao.deleteReservation(id);
                    
                    if (deleted) {
                        req.setAttribute("message", "✅ Reservation #" + id + " has been successfully cancelled!");
                        req.setAttribute("reservation", null); // Clear the reservation details
                    } else {
                        req.setAttribute("message", "❌ Failed to cancel reservation. Please try again.");
                        req.setAttribute("reservation", reservation);
                    }
                } else {
                    req.setAttribute("message", "❌ Reservation with ID " + id + " not found!");
                }
                
            } catch (NumberFormatException e) {
                req.setAttribute("message", "❌ Invalid Reservation ID!");
            }
        } else {
            req.setAttribute("message", "❌ No Reservation ID provided!");
        }
        
        req.getRequestDispatcher("reservationdelete.jsp").forward(req, res);
    }
}