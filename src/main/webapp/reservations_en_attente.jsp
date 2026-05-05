<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<c:if test="${sessionScope.role != 'AGENT' and sessionScope.role != 'ADMIN'}">
    <c:redirect url="/login.jsp"/>
</c:if>

<div class="container">
    <div class="page-title">⏳ Réservations en attente</div>

    <c:choose>
        <c:when test="${empty reservations}">
            <div style="text-align:center;padding:3rem;color:var(--gris-clair);">
                <div style="font-size:3rem;">✅</div>
                <p style="margin-top:1rem;">Aucune réservation en attente.</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Client</th>
                            <th>Véhicule</th>
                            <th>Date début</th>
                            <th>Date fin</th>
                            <th>Montant</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="r" items="${reservations}">
                        <tr>
                            <td><strong>#${r.id}</strong></td>
                            <td>
                                <strong>${r.client.prenom} ${r.client.nom}</strong><br>
                                <small style="color:var(--gris-clair);">${r.client.email}</small>
                            </td>
                            <td>${r.bien.marque} ${r.bien.modele}</td>
                            <td>${r.dateDebut}</td>
                            <td>${r.dateFin}</td>
                            <td><strong><fmt:formatNumber value="${r.montantTotal}" maxFractionDigits="2"/> DT</strong></td>
                            <td>
                                <div style="display:flex;gap:0.5rem;">
                                    <a href="${pageContext.request.contextPath}/confirmerReservation?id=${r.id}&action=confirmer"
                                       class="btn btn-success"
                                       style="font-size:0.8rem;padding:0.35rem 0.8rem;"
                                       onclick="return confirm('Confirmer cette réservation ?')">
                                        ✓ Confirmer
                                    </a>
                                    <a href="${pageContext.request.contextPath}/confirmerReservation?id=${r.id}&action=annuler"
                                       class="btn btn-danger"
                                       style="font-size:0.8rem;padding:0.35rem 0.8rem;"
                                       onclick="return confirm('Refuser cette réservation ?')">
                                        ✗ Refuser
                                    </a>
                                </div>
                            </td>
                        </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
</body>
</html>
