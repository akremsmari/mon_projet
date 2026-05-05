<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<c:if test="${sessionScope.client == null}">
    <c:redirect url="/login.jsp"/>
</c:if>
<style>
    .welcome-hero {
        background: var(--noir);
        color: var(--blanc);
        padding: 3.5rem 2rem;
        text-align: center;
    }
    .welcome-hero h1 { font-family: 'Syne', sans-serif; font-size: 2.5rem; font-weight: 800; }
    .welcome-hero h1 span { color: var(--or); }
    .welcome-hero p { opacity: 0.7; margin-top: 0.6rem; font-size: 1rem; }
    .welcome-hero .btn { margin-top: 1.5rem; font-size: 1rem; padding: 0.8rem 2rem; }
    .quick-actions {
        max-width: 800px;
        margin: 3rem auto;
        padding: 0 1.5rem;
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
        gap: 1.2rem;
    }
    .action-card {
        background: #fff;
        border-radius: 10px;
        padding: 1.8rem 1.5rem;
        box-shadow: 0 2px 12px rgba(0,0,0,0.07);
        text-align: center;
        text-decoration: none;
        color: var(--noir);
        transition: transform 0.2s, box-shadow 0.2s;
        border-bottom: 3px solid transparent;
    }
    .action-card:hover { transform: translateY(-3px); box-shadow: 0 8px 25px rgba(0,0,0,0.12); border-bottom-color: var(--or); }
    .action-icon { font-size: 2.5rem; margin-bottom: 0.8rem; }
    .action-title { font-family: 'Syne', sans-serif; font-weight: 700; font-size: 1rem; margin-bottom: 0.3rem; }
    .action-sub { font-size: 0.82rem; color: var(--gris-clair); }
</style>

<div class="welcome-hero">
    <h1>Bienvenue, <span>${sessionScope.client.prenom}</span> 👋</h1>
    <p>Que souhaitez-vous faire aujourd'hui ?</p>
    <a href="${pageContext.request.contextPath}/listBiens" class="btn btn-primary">🚗 Parcourir les véhicules</a>
</div>

<div class="quick-actions">
    <a href="${pageContext.request.contextPath}/listBiens" class="action-card">
        <div class="action-icon">🚗</div>
        <div class="action-title">Catalogue</div>
        <div class="action-sub">Parcourir tous les véhicules disponibles</div>
    </a>
    <a href="${pageContext.request.contextPath}/mes_reservations" class="action-card">
        <div class="action-icon">📋</div>
        <div class="action-title">Mes réservations</div>
        <div class="action-sub">Consulter et gérer mes réservations</div>
    </a>
    <a href="${pageContext.request.contextPath}/modifier_profil" class="action-card">
        <div class="action-icon">⚙️</div>
        <div class="action-title">Mon profil</div>
        <div class="action-sub">Modifier mes informations personnelles</div>
    </a>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
</body>
</html>
