<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="main.project.beans.Booking" %>
<%@ page import="main.project.beans.Passenger" %>
<%@ page import="main.project.beans.FlightSeatPriceDetail" %>
<%@ page import="java.util.List" %>
<%@ page import="java.math.BigDecimal" %>

<%
    List<FlightSeatPriceDetail> seatDetails = (List<FlightSeatPriceDetail>) request.getAttribute("flightDetails");
    Integer flightInstanceId = (Integer) request.getAttribute("flightInstanceId");
    Integer passengerId = (Integer) request.getAttribute("passengerId");
%>

<div class="container mt-5">
    <h3>📋 Choisir le nombre de places par type</h3>

    <form method="post" action="bookings?action=createMultipleBookings">
        <input type="hidden" name="passengerId" value="<%= passengerId %>">
        <input type="hidden" name="flightInstanceId" value="<%= flightInstanceId %>">

        <div class="table-responsive">
            <table class="table table-striped table-bordered align-middle text-center">
                <thead class="table-dark">
                    <tr>
                        <th>Classe</th>
                        <th>Places disponibles</th>
                        <th>Prix adulte (Ar)</th>
                        <th>Prix enfant (Ar)</th>
                        <th>Prix bébé (Ar)</th>
                        <th>Adultes</th>
                        <th>Enfants</th>
                        <th>Bébés</th>
                    </tr>
                </thead>
                <tbody>
                <% if (seatDetails != null && !seatDetails.isEmpty()) {
                    for (FlightSeatPriceDetail detail : seatDetails) {
                        // Calcul prix bébé si non fourni, par exemple 10% du prix adulte
                        BigDecimal babyPrice = (detail.getPrice() != null) ? detail.getPrice().multiply(new BigDecimal("0.1")) : BigDecimal.ZERO;
                %>
                    <tr>
                        <td><%= detail.getClassName() %></td>
                        <td><%= detail.getAvailableSeats() %></td>
                        <td><%= detail.getPrice() != null ? String.format("%.2f", detail.getPrice()) : "N/A" %></td>
                        <td><%= detail.getChildPrice() != null ? String.format("%.2f", detail.getChildPrice()) : "N/A" %></td>
                        <td><%= String.format("%.2f", babyPrice) %></td>
                        <td>
                            <input type="number" name="seatsToBookAdult_<%= detail.getAircraftClassSeatId() %>" 
                                   min="0" max="<%= detail.getAvailableSeats() %>" value="0">
                        </td>
                        <td>
                            <input type="number" name="seatsToBookChild_<%= detail.getAircraftClassSeatId() %>" 
                                   min="0" max="<%= detail.getAvailableSeats() %>" value="0">
                        </td>
                        <td>
                            <input type="number" name="seatsToBookBaby_<%= detail.getAircraftClassSeatId() %>" 
                                   min="0" max="<%= detail.getAvailableSeats() %>" value="0">
                        </td>
                    </tr>
                <%  } 
                   } else { %>
                    <tr>
                        <td colspan="8" class="text-center fw-bold">Aucune classe disponible pour ce vol</td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>

        <button type="submit" class="btn btn-primary mt-3">Réserver</button>
    </form>

    <!-- Lien pour revenir aux détails du vol -->
    <% if (flightInstanceId != null) { %>
        <div class="mt-3">
            <a href="bookings?action=listBookings&flightInstanceId=<%= flightInstanceId %>" class="btn btn-secondary">
                ⬅️ Retour aux détails du vol
            </a>
        </div>
    <% } %>
</div>
