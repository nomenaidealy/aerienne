<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="main.project.beans.Booking" %>
<%@ page import="main.project.beans.Passenger" %>
<%@ page import="java.util.List" %>

<%
    List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
    double totalAmountSum = 0.0;
    if (bookings != null) {
        for (Booking b : bookings) {
            totalAmountSum += b.getTotalAmount();
        }
    }
%>

<div class="container mt-5">
    <h2 class="mb-4">📋 Réservations pour ce Vol</h2>

    <div class="table-responsive">
        <table class="table table-striped table-bordered align-middle text-center">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Booking Reference</th>
                    <th>Passenger</th>
                    <th>Seat Number</th>
                    <th>Booking Date</th>
                    <th>Total Amount (Ar)</th>
                    <th>Status</th>
                    <th>Aircraft Class Seat ID</th>
                    <th>Child Count</th>
                    <th>Baby Count</th>
                </tr>
            </thead>
            <tbody>
            <% if (bookings != null && !bookings.isEmpty()) {
                for (Booking b : bookings) { %>
                <tr>
                    <td><%= b.getId() %></td>
                    <td><%= b.getBookingReference() %></td>
                    <td><%= b.getPassenger() != null ? b.getPassenger().getFirstName() + " " + b.getPassenger().getLastName() : "N/A" %></td>
                    <td><%= b.getSeatNumber() %></td>
                    <td><%= b.getBookingDate() != null ? b.getBookingDate() : "N/A" %></td>
                    <td><%= String.format("%.2f", b.getTotalAmount()) %></td>
                    <td><%= b.getStatus() %></td>
                    <td><%= b.getAircraftClassSeatId() %></td>
                    <td><%= b.getChildCount() %></td>
                    <td><%= b.getBabyCount() %></td>
                </tr>
            <% } %>
                <tr class="table-warning fw-bold">
                    <td colspan="5" class="text-end">💰 Total des réservations :</td>
                    <td colspan="5"><%= String.format("%.2f", totalAmountSum) %> Ar</td>
                </tr>
            <% } else { %>
                <tr>
                    <td colspan="10" class="text-center fw-bold">Aucune réservation pour ce vol</td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>
