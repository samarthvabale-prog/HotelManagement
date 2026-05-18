package com.servlet;

import com.dao.ReservationDAO;
import com.model.Reservation;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;

@WebServlet("/AddReservationServlet")
public class AddReservationServlet extends HttpServlet {

    private final ReservationDAO dao = new ReservationDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            // DEBUG: Print all parameters
            System.out.println("=== DEBUG: AddReservationServlet Called ===");
            
            String name = req.getParameter("customerName");
            String room = req.getParameter("roomNumber");
            String checkInStr = req.getParameter("checkIn");
            String checkOutStr = req.getParameter("checkOut");
            String amountStr = req.getParameter("totalAmount");
            
            System.out.println("customerName: " + name);
            System.out.println("roomNumber: " + room);
            System.out.println("checkIn: " + checkInStr);
            System.out.println("checkOut: " + checkOutStr);
            System.out.println("totalAmount: " + amountStr);
            
            // Check for null values
            if (name == null || name.trim().isEmpty()) {
                req.setAttribute("message", "Customer name is required!");
                req.getRequestDispatcher("reservationadd.jsp").forward(req, res);
                return;
            }
            
            if (room == null || room.trim().isEmpty()) {
                req.setAttribute("message", "Room number is required!");
                req.getRequestDispatcher("reservationadd.jsp").forward(req, res);
                return;
            }
            
            if (checkInStr == null || checkOutStr == null) {
                req.setAttribute("message", "Check-in and Check-out dates are required!");
                req.getRequestDispatcher("reservationadd.jsp").forward(req, res);
                return;
            }
            
            name = name.trim();
            room = room.trim();

            Date in = Date.valueOf(checkInStr);
            Date out = Date.valueOf(checkOutStr);
            BigDecimal amt = new BigDecimal(amountStr);

            System.out.println("Parsed - Date In: " + in + ", Date Out: " + out + ", Amount: " + amt);

            // Validation
            if (amt.compareTo(BigDecimal.ZERO) < 0) {
                req.setAttribute("message", "Amount cannot be negative!");
                req.getRequestDispatcher("reservationadd.jsp").forward(req, res);
                return;
            }
            
            // Check if check-out is after check-in
            if (out.before(in)) {
                req.setAttribute("message", "Check-out date must be after check-in date!");
                req.getRequestDispatcher("reservationadd.jsp").forward(req, res);
                return;
            }

            Reservation r = new Reservation();
            r.setCustomerName(name);
            r.setRoomNumber(room);
            r.setCheckIn(in);
            r.setCheckOut(out);
            r.setTotalAmount(amt);

            System.out.println("Calling dao.addReservation()...");
            boolean ok = dao.addReservation(r);
            System.out.println("dao.addReservation returned: " + ok);

            if (ok) {
                req.setAttribute("message", "Reservation added successfully!");
            } else {
                req.setAttribute("message", "Failed to add reservation. Please check database connection.");
            }

        } catch (Exception e) {
            System.err.println("ERROR in AddReservationServlet: " + e.getMessage());
            e.printStackTrace();
            req.setAttribute("message", "Error: " + e.getMessage());
        }

        req.getRequestDispatcher("reservationadd.jsp").forward(req, res);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.sendRedirect("reservationadd.jsp");
    }
}