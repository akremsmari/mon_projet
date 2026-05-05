<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<style>
    .confirm-wrap {
        max-width: 550px;
        margin: 4rem auto;
        padding: 0 1.5rem;
        text-align: center;
    }
    .confirm-icon { font-size: 4rem; margin-bottom: 1rem; }
    .confirm-title {
        font-family: 'Syne', sans-serif;
        font-size: 2rem;
        font-weight: 800;
        margin-bottom: 0.5rem;
    }
    .confirm-sub { color: var(--gris-clair); margin-bottom: 2rem; }
    .confirm-card {
        background: #fff;
        border-radius: 10px;
        padding: 1.8rem;
        box-shadow: 0 2px 20px rgba(0,0,0,0.08);
        margin-bottom: 1.5rem;
        text-align: left;
    }
    .row-info {
        display: flex;
        justify-content: space-between;
        padding: 0.6rem 0;
        border-bottom: 1px solid #f0f0f0;
        font-size: 0.9rem;
    }
    .row-info:last-child { border-bottom: none; }
    .row-info .key { color: var(--gris-clair); }
    .row-info .val { font-weight: 600; }
    .total-row {
        display: flex;
        justify-content: space-between;
        padding: 0.8rem 0 0;
        margin-top: 0.5rem;
        border-top: 2px solid var(--or);
    }
    .total-row .key { font-family: 'Syne', sans-serif; font-weight: 700; }
    .total-row .val { font-family: 'Syne', sans-serif; font-size: 1.4rem; font-weight: 800; color: var(--or); }
    .confirm-actions { display: flex; gap: 1rem; justify-content: center; }
</style>

<div class="confirm-wrap">
    <div class="confirm-icon">🎉</div>
    <div class="confirm-title">Réservation effectuée !</div>
    <div class="confirm-sub">Votre demande est en attente de confirmation par un agent.</div>

    <div class="confirm-card">
        <div class="row-info">
            <span class="key">Véhicule</span>
            <span class="val">${reservation.bien.marque} ${reservation.bien.modele}</span>
        </div>
        <div class="row-info">
            <span class="key">Client</span>
            <span class="val">${reservation.client.prenom} ${reservation.client.nom}</span>
        </div>
        <div class="row-info">
            <span class="key">Date début</span>
            <span class="val">${reservation.dateDebut}</span>
        </div>
        <div class="row-info">
            <span class="key">Date fin</span>
            <span class="val">${reservation.dateFin}</span>
        </div>
        <div class="row-info">
            <span class="key">Durée</span>
            <span class="val">${reservation.nbJours} jour(s)</span>
        </div>
        <div class="row-info">
            <span class="key">Statut</span>
            <span class="val"><span class="badge badge-attente">⏳ En attente</span></span>
        </div>
        <div class="total-row">
            <span class="key">Total</span>
            <span class="val"><fmt:formatNumber value="${reservation.montantTotal}" maxFractionDigits="2"/> DT</span>
        </div>
    </div>

    <div class="confirm-actions">
        <a href="${pageContext.request.contextPath}/mes_reservations" class="btn btn-primary">Mes réservations</a>
        <a href="${pageContext.request.contextPath}/listBiens" class="btn btn-outline">Continuer</a>
    </div>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
</body>
</html>
