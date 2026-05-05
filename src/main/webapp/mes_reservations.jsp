<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<c:if test="${sessionScope.client == null}">
    <c:redirect url="/login.jsp"/>
</c:if>

<div class="container">
    <div class="page-title">Mes Réservations</div>

    <c:choose>
        <c:when test="${empty reservations}">
            <div style="text-align:center;padding:4rem 2rem;color:var(--gris-clair);">
                <div style="font-size:4rem;margin-bottom:1rem;">📋</div>
                <p style="margin-bottom:1.5rem;">Vous n'avez aucune réservation pour le moment.</p>
                <a href="${pageContext.request.contextPath}/listBiens" class="btn btn-primary">Parcourir les véhicules</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Véhicule</th>
                            <th>Date début</th>
                            <th>Date fin</th>
                            <th>Durée</th>
                            <th>Montant</th>
                            <th>Statut</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="r" items="${reservations}">
                        <tr>
                            <td><strong>#${r.id}</strong></td>
                            <td>
                                <strong>${r.bien.marque} ${r.bien.modele}</strong>
                            </td>
                            <td>${r.dateDebut}</td>
                            <td>${r.dateFin}</td>
                            <td>${r.nbJours} j.</td>
                            <td><strong><fmt:formatNumber value="${r.montantTotal}" maxFractionDigits="2"/> DT</strong></td>
                            <td>
                                <c:choose>
                                    <c:when test="${r.statut == 'EN_ATTENTE'}"><span class="badge badge-attente">⏳ En attente</span></c:when>
                                    <c:when test="${r.statut == 'CONFIRMEE'}"><span class="badge badge-confirmee">✓ Confirmée</span></c:when>
                                    <c:when test="${r.statut == 'ANNULEE'}"><span class="badge badge-annulee">✗ Annulée</span></c:when>
                                    <c:otherwise><span class="badge badge-terminee">${r.statut}</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${r.statut == 'EN_ATTENTE'}">
                                    <a href="${pageContext.request.contextPath}/annuler_reservation?id=${r.id}"
                                       class="btn btn-danger"
                                       style="font-size:0.8rem;padding:0.3rem 0.7rem;"
                                       onclick="return confirm('Annuler cette réservation ?')">
                                        Annuler
                                    </a>
                                </c:if>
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
