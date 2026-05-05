<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<c:if test="${sessionScope.role != 'AGENT'}">
    <c:redirect url="/login.jsp"/>
</c:if>
<style>s
    .agent-hero {
        background: linear-gradient(135deg, var(--noir) 60%, #001a0a 100%);
        color: var(--blanc);
        padding: 3rem 2rem;
        text-align: center;
        border-bottom: 3px solid var(--or);
    }
    .agent-hero h1 { font-family: 'Syne', sans-serif; font-size: 2.2rem; font-weight: 800; }
    .agent-hero h1 span { color: var(--or); }
    .agent-hero p { opacity: 0.65; margin-top: 0.4rem; }
    .agent-grid {
        max-width: 900px;
        margin: 2.5rem auto;
        padding: 0 1.5rem;
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
        gap: 1.2rem;
    }
    .agent-card {
        background: #fff;
        border-radius: 10px;
        padding: 2rem 1.5rem;
        box-shadow: 0 2px 15px rgba(0,0,0,0.08);
        text-align: center;
        text-decoration: none;
        color: var(--noir);
        transition: all 0.2s;
        border-top: 4px solid var(--succes);
    }
    .agent-card:hover { transform: translateY(-4px); box-shadow: 0 10px 30px rgba(0,0,0,0.13); }
    .agent-icon { font-size: 2.8rem; margin-bottom: 0.8rem; }
    .agent-title { font-family: 'Syne', sans-serif; font-weight: 700; font-size: 1.05rem; margin-bottom: 0.3rem; }
    .agent-sub { font-size: 0.82rem; color: var(--gris-clair); }
</style>

<div class="agent-hero">
    <h1>🔧 Espace <span>Agent</span></h1>
    <p>Bonjour ${sessionScope.agent.prenom}, gérez les biens et les réservations</p>
</div>

<div class="agent-grid">
    <a href="${pageContext.request.contextPath}/listBiens" class="agent-card">
        <div class="agent-icon">🚗</div>
        <div class="agent-title">Catalogue</div>
        <div class="agent-sub">Voir et gérer tous les véhicules</div>
    </a>
    <a href="${pageContext.request.contextPath}/ajouterBien" class="agent-card">
        <div class="agent-icon">➕</div>
        <div class="agent-title">Ajouter un bien</div>
        <div class="agent-sub">Ajouter un nouveau véhicule à la flotte</div>
    </a>
    <a href="${pageContext.request.contextPath}/reservations_en_attente" class="agent-card">
        <div class="agent-icon">⏳</div>
        <div class="agent-title">Réservations en attente</div>
        <div class="agent-sub">Confirmer ou refuser les demandes</div>
    </a>
    <a href="${pageContext.request.contextPath}/reservations_filtrees" class="agent-card">
        <div class="agent-icon">📋</div>
        <div class="agent-title">Toutes les réservations</div>
        <div class="agent-sub">Consulter l'historique complet</div>
    </a>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
</body>
</html>
