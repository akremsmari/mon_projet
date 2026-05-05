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
<style>
    .filter-card {
        background: #fff;
        border-radius: 8px;
        padding: 1.2rem 1.5rem;
        box-shadow: 0 2px 10px rgba(0,0,0,0.06);
        margin-bottom: 1.5rem;
    }
    .filter-card form {
        display: flex;
        flex-wrap: wrap;
        gap: 0.8rem;
        align-items: flex-end;
    }
    .filter-card .fg { display: flex; flex-direction: column; gap: 0.25rem; }
    .filter-card label { font-size: 0.75rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; color: var(--gris-clair); }
    .filter-card input, .filter-card select {
        padding: 0.45rem 0.7rem;
        border: 1.5px solid #ddd;
        border-radius: 4px;
        font-size: 0.85rem;
        min-width: 130px;
    }
    .filter-card input:focus, .filter-card select:focus { outline: none; border-color: var(--or); }
</style>

<div class="container">
    <div class="page-title">Toutes les Réservations</div>

    <div class="filter-card">
        <form action="${pageContext.request.contextPath}/reservations_filtrees" method="get">
            <div class="fg">
                <label>Statut</label>
                <select name="statut">
                    <option value="">Tous</option>
                    <option value="EN_ATTENTE" ${param.statut=='EN_ATTENTE'?'selected':''}>En attente</option>
                    <option value="CONFIRMEE" ${param.statut=='CONFIRMEE'?'selected':''}>Confirmée</option>
                    <option value="ANNULEE" ${param.statut=='ANNULEE'?'selected':''}>Annulée</option>
                    <option value="TERMINEE" ${param.statut=='TERMINEE'?'selected':''}>Terminée</option>
                </select>
            </div>
            <div class="fg">
                <label>Du</label>
                <input type="date" name="dateDebut" value="${param.dateDebut}">
            </div>
            <div class="fg">
                <label>Au</label>
                <input type="date" name="dateFin" value="${param.dateFin}">
            </div>
            <div class="fg">
                <label>Client</label>
                <input type="text" name="nomClient" placeholder="Nom / prénom..." value="${param.nomClient}">
            </div>
            <div class="fg">
                <label>Marque</label>
                <input type="text" name="marque" placeholder="Marque..." value="${param.marque}">
            </div>
            <button type="submit" class="btn btn-primary" style="padding:0.45rem 1.2rem;font-size:0.85rem;">Filtrer</button>
            <a href="${pageContext.request.contextPath}/reservations_filtrees" class="btn btn-outline" style="padding:0.45rem 1rem;font-size:0.85rem;">Réinitialiser</a>
        </form>
    </div>

    <c:choose>
        <c:when test="${empty reservations}">
            <div style="text-align:center;padding:3rem;color:var(--gris-clair);">
                <div style="font-size:3rem;">🔍</div>
                <p>Aucune réservation trouvée.</p>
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
                            <th>Début</th>
                            <th>Fin</th>
                            <th>Montant</th>
                            <th>Statut</th>
                            <th>Réservé le</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="r" items="${reservations}">
                        <tr>
                            <td><strong>#${r.id}</strong></td>
                            <td>
                                ${r.client.prenom} ${r.client.nom}<br>
                                <small style="color:var(--gris-clair);">${r.client.email}</small>
                            </td>
                            <td>${r.bien.marque} ${r.bien.modele}</td>
                            <td>${r.dateDebut}</td>
                            <td>${r.dateFin}</td>
                            <td><fmt:formatNumber value="${r.montantTotal}" maxFractionDigits="2"/> DT</td>
                            <td>
                                <c:choose>
                                    <c:when test="${r.statut == 'EN_ATTENTE'}"><span class="badge badge-attente">⏳ En attente</span></c:when>
                                    <c:when test="${r.statut == 'CONFIRMEE'}"><span class="badge badge-confirmee">✓ Confirmée</span></c:when>
                                    <c:when test="${r.statut == 'ANNULEE'}"><span class="badge badge-annulee">✗ Annulée</span></c:when>
                                    <c:otherwise><span class="badge badge-terminee">${r.statut}</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td style="font-size:0.82rem;color:var(--gris-clair);">${r.dateReservation}</td>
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
