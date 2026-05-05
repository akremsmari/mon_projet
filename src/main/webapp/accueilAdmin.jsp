<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<c:if test="${sessionScope.role != 'ADMIN'}">
    <c:redirect url="/login.jsp"/>
</c:if>
<style>
    .admin-hero {
        background: linear-gradient(135deg, var(--noir) 60%, #1a1500 100%);
        color: var(--blanc);
        padding: 3rem 2rem;
        text-align: center;
        border-bottom: 3px solid var(--or);
    }
    .admin-hero h1 { font-family: 'Syne', sans-serif; font-size: 2.2rem; font-weight: 800; }
    .admin-hero h1 span { color: var(--or); }
    .admin-hero p { opacity: 0.65; margin-top: 0.4rem; }
    .admin-grid {
        max-width: 900px;
        margin: 2.5rem auto;
        padding: 0 1.5rem;
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
        gap: 1.2rem;
    }
    .admin-card {
        background: #fff;
        border-radius: 10px;
        padding: 2rem 1.5rem;
        box-shadow: 0 2px 15px rgba(0,0,0,0.08);
        text-align: center;
        text-decoration: none;
        color: var(--noir);
        transition: all 0.2s;
        border-top: 4px solid var(--or);
    }
    .admin-card:hover { transform: translateY(-4px); box-shadow: 0 10px 30px rgba(0,0,0,0.13); }
    .admin-icon { font-size: 2.8rem; margin-bottom: 0.8rem; }
    .admin-title { font-family: 'Syne', sans-serif; font-weight: 700; font-size: 1.05rem; margin-bottom: 0.3rem; }
    .admin-sub { font-size: 0.82rem; color: var(--gris-clair); }
</style>

<div class="admin-hero">
    <h1>👑 Espace <span>Administrateur</span></h1>
    <p>Bonjour ${sessionScope.client.prenom}, gérez votre plateforme AutoLoc</p>
</div>

<div class="admin-grid">
    <a href="${pageContext.request.contextPath}/agentList" class="admin-card">
        <div class="admin-icon">👤</div>
        <div class="admin-title">Gestion des Agents</div>
        <div class="admin-sub">Ajouter, modifier et supprimer des agents</div>
    </a>
    <a href="${pageContext.request.contextPath}/listBiens" class="admin-card">
        <div class="admin-icon">🚗</div>
        <div class="admin-title">Catalogue</div>
        <div class="admin-sub">Voir tous les véhicules de la flotte</div>
    </a>
    <a href="${pageContext.request.contextPath}/reservations_filtrees" class="admin-card">
        <div class="admin-icon">📊</div>
        <div class="admin-title">Toutes les réservations</div>
        <div class="admin-sub">Filtrer et consulter toutes les réservations</div>
    </a>
    <a href="${pageContext.request.contextPath}/reservations_en_attente" class="admin-card">
        <div class="admin-icon">⏳</div>
        <div class="admin-title">En attente</div>
        <div class="admin-sub">Réservations en attente de traitement</div>
    </a>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
</body>
</html>
