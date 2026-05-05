<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<style>
    .detail-wrap {
        max-width: 1000px;
        margin: 2.5rem auto;
        padding: 0 1.5rem;
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 2rem;
        align-items: start;
    }
    .detail-img {
        width: 100%;
        border-radius: 10px;
        height: 320px;
        object-fit: cover;
        background: #111;
    }
    .detail-img-placeholder {
        width: 100%;
        height: 320px;
        background: linear-gradient(135deg, #1a1a1a, #333);
        border-radius: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 5rem;
        color: var(--or);
    }
    .detail-info { padding: 0.5rem 0; }
    .detail-badge { margin-bottom: 0.8rem; }
    .detail-title {
        font-family: 'Syne', sans-serif;
        font-size: 2rem;
        font-weight: 800;
        line-height: 1.1;
        margin-bottom: 0.4rem;
    }
    .detail-sub { color: var(--gris-clair); margin-bottom: 1.5rem; }
    .detail-specs {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 0.7rem;
        margin-bottom: 1.5rem;
    }
    .spec-item {
        background: #f5f3ee;
        padding: 0.6rem 0.9rem;
        border-radius: 6px;
    }
    .spec-label { font-size: 0.7rem; text-transform: uppercase; letter-spacing: 0.5px; color: var(--gris-clair); font-weight: 600; }
    .spec-value { font-size: 0.95rem; font-weight: 600; margin-top: 0.1rem; }
    .prix-big {
        font-family: 'Syne', sans-serif;
        font-size: 2.2rem;
        font-weight: 800;
        color: var(--or);
        margin-bottom: 1.2rem;
    }
    .prix-big span { font-size: 1rem; color: var(--gris-clair); font-weight: 400; }
    .detail-desc {
        background: #fff;
        border: 1.5px solid #eee;
        border-radius: 6px;
        padding: 1rem;
        font-size: 0.9rem;
        line-height: 1.7;
        color: var(--gris-clair);
        margin-bottom: 1.2rem;
    }
    .detail-actions { display: flex; gap: 0.8rem; flex-wrap: wrap; }
    @media(max-width:700px){ .detail-wrap{grid-template-columns:1fr;} }
</style>

<div class="detail-wrap">
    <div>
        <c:choose>
            <c:when test="${not empty bien.imageUrl}">
                <img src="${bien.imageUrl}" alt="${bien.marque}" class="detail-img">
            </c:when>
            <c:otherwise>
                <div class="detail-img-placeholder">🚗</div>
            </c:otherwise>
        </c:choose>
    </div>
    <div class="detail-info">
        <div class="detail-badge">
            <c:choose>
                <c:when test="${bien.disponible}"><span class="badge badge-dispo">✓ Disponible</span></c:when>
                <c:otherwise><span class="badge badge-indispo">✗ Indisponible</span></c:otherwise>
            </c:choose>
        </div>
        <div class="detail-title">${bien.marque}<br>${bien.modele}</div>
        <div class="detail-sub">Année ${bien.annee}</div>

        <div class="detail-specs">
            <div class="spec-item">
                <div class="spec-label">Carburant</div>
                <div class="spec-value">⛽ ${bien.carburant}</div>
            </div>
            <div class="spec-item">
                <div class="spec-label">Transmission</div>
                <div class="spec-value">⚙️ ${bien.transmission}</div>
            </div>
            <div class="spec-item">
                <div class="spec-label">Places</div>
                <div class="spec-value">💺 ${bien.nbPlaces} places</div>
            </div>
            <div class="spec-item">
                <div class="spec-label">Référence</div>
                <div class="spec-value">#${bien.id}</div>
            </div>
        </div>

        <div class="prix-big">
            <fmt:formatNumber value="${bien.prixParJour}" maxFractionDigits="2"/> DT
            <span>/ jour</span>
        </div>

        <c:if test="${not empty bien.description}">
            <div class="detail-desc">${bien.description}</div>
        </c:if>

        <div class="detail-actions">
            <c:choose>
                <c:when test="${sessionScope.client != null and sessionScope.role != 'ADMIN' and bien.disponible}">
                    <a href="${pageContext.request.contextPath}/reservation?id=${bien.id}" class="btn btn-primary">📅 Réserver maintenant</a>
                </c:when>
                <c:when test="${sessionScope.client == null}">
                    <a href="${pageContext.request.contextPath}/login" class="btn btn-primary">Connectez-vous pour réserver</a>
                </c:when>
                <c:otherwise>
                    <button class="btn btn-dark" disabled>Indisponible</button>
                </c:otherwise>
            </c:choose>
            <a href="${pageContext.request.contextPath}/listBiens" class="btn btn-outline">← Retour</a>
            <c:if test="${sessionScope.role == 'AGENT' or sessionScope.role == 'ADMIN'}">
                <a href="${pageContext.request.contextPath}/modifierBien?id=${bien.id}" class="btn btn-dark">✏️ Modifier</a>
            </c:if>
        </div>
    </div>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
</body>
</html>
