<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<c:if test="${sessionScope.client == null}">
    <c:redirect url="/login.jsp"/>
</c:if>
<style>
    .profil-wrap { max-width: 600px; margin: 2.5rem auto; padding: 0 1.5rem; }
    .profil-card {
        background: #fff;
        border-radius: 10px;
        box-shadow: 0 2px 20px rgba(0,0,0,0.08);
        overflow: hidden;
    }
    .profil-header {
        background: var(--noir);
        color: var(--blanc);
        padding: 2rem;
        display: flex;
        align-items: center;
        gap: 1.5rem;
    }
    .profil-avatar {
        width: 70px;
        height: 70px;
        border-radius: 50%;
        background: var(--or);
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: 'Syne', sans-serif;
        font-size: 1.8rem;
        font-weight: 800;
        color: var(--noir);
        flex-shrink: 0;
    }
    .profil-name { font-family: 'Syne', sans-serif; font-size: 1.4rem; font-weight: 700; }
    .profil-role { opacity: 0.6; font-size: 0.85rem; margin-top: 0.2rem; }
    .profil-body { padding: 1.5rem 2rem; }
    .info-row {
        display: flex;
        justify-content: space-between;
        padding: 0.7rem 0;
        border-bottom: 1px solid #f0f0f0;
        font-size: 0.9rem;
    }
    .info-row:last-child { border-bottom: none; }
    .info-label { color: var(--gris-clair); font-weight: 500; }
    .info-val { font-weight: 600; }
    .profil-actions { padding: 1rem 2rem; background: #fafafa; border-top: 1px solid #eee; display: flex; gap: 0.8rem; }
</style>

<div class="profil-wrap">
    <div class="page-title">Mon Profil</div>
    <div class="profil-card">
        <div class="profil-header">
            <div class="profil-avatar">
                ${fn:substring(sessionScope.client.prenom, 0, 1)}${fn:substring(sessionScope.client.nom, 0, 1)}
            </div>
            <div>
                <div class="profil-name">${sessionScope.client.prenom} ${sessionScope.client.nom}</div>
                <div class="profil-role">${sessionScope.client.role}</div>
            </div>
        </div>
        <div class="profil-body">
            <div class="info-row">
                <span class="info-label">Email</span>
                <span class="info-val">${sessionScope.client.email}</span>
            </div>
            <div class="info-row">
                <span class="info-label">Téléphone</span>
                <span class="info-val">${not empty sessionScope.client.telephone ? sessionScope.client.telephone : '—'}</span>
            </div>
            <div class="info-row">
                <span class="info-label">Membre depuis</span>
                <span class="info-val">${sessionScope.client.dateCreation}</span>
            </div>
        </div>
        <div class="profil-actions">
            <a href="${pageContext.request.contextPath}/modifier_profil" class="btn btn-primary">✏️ Modifier le profil</a>
            <a href="${pageContext.request.contextPath}/mes_reservations" class="btn btn-outline">📋 Mes réservations</a>
        </div>
    </div>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
</body>
</html>
