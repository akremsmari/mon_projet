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
<style>
    .resa-wrap {
        max-width: 900px;
        margin: 2.5rem auto;
        padding: 0 1.5rem;
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 2rem;
        align-items: start;
    }
    .resa-recap {
        background: var(--noir);
        color: var(--blanc);
        border-radius: 10px;
        padding: 2rem;
    }
    .resa-recap h2 {
        font-family: 'Syne', sans-serif;
        font-size: 1.5rem;
        color: var(--or);
        margin-bottom: 1.2rem;
    }
    .resa-recap img {
        width: 100%;
        height: 160px;
        object-fit: cover;
        border-radius: 6px;
        margin-bottom: 1rem;
    }
    .resa-recap .stat { margin-bottom: 0.6rem; font-size: 0.9rem; opacity: 0.85; }
    .resa-recap .stat strong { color: var(--or); }
    .resa-form { background: #fff; border-radius: 10px; padding: 2rem; box-shadow: 0 2px 20px rgba(0,0,0,0.08); }
    .resa-form h2 { font-family: 'Syne', sans-serif; font-size: 1.4rem; margin-bottom: 1.5rem; }
    #total-display {
        background: #f5f3ee;
        border-radius: 6px;
        padding: 1rem;
        margin: 1rem 0;
        font-family: 'Syne', sans-serif;
    }
    #total-display .total-label { font-size: 0.8rem; color: var(--gris-clair); text-transform: uppercase; letter-spacing: 0.5px; }
    #total-display .total-val { font-size: 2rem; font-weight: 800; color: var(--or); }
    #total-display .total-detail { font-size: 0.8rem; color: var(--gris-clair); }
    @media(max-width:650px){ .resa-wrap{grid-template-columns:1fr;} }
</style>

<div class="resa-wrap">
    <div class="resa-recap">
        <h2>📋 Récapitulatif</h2>
        <c:if test="${not empty bien.imageUrl}">
            <img src="${bien.imageUrl}" alt="${bien.marque}">
        </c:if>
        <div class="stat"><strong>${bien.marque} ${bien.modele}</strong></div>
        <div class="stat">Année : <strong>${bien.annee}</strong></div>
        <div class="stat">Carburant : <strong>${bien.carburant}</strong></div>
        <div class="stat">Transmission : <strong>${bien.transmission}</strong></div>
        <div class="stat">Places : <strong>${bien.nbPlaces}</strong></div>
        <div class="stat">Tarif : <strong><fmt:formatNumber value="${bien.prixParJour}" maxFractionDigits="2"/> DT/jour</strong></div>
    </div>

    <div class="resa-form">
        <h2>📅 Choisir vos dates</h2>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/reservation" method="post" onsubmit="return valider()">
            <input type="hidden" name="bienId" value="${bien.id}">
            <div class="form-group">
                <label>Date de début *</label>
                <input type="date" name="dateDebut" id="dateDebut" required onchange="calculerTotal()">
            </div>
            <div class="form-group">
                <label>Date de fin *</label>
                <input type="date" name="dateFin" id="dateFin" required onchange="calculerTotal()">
            </div>

            <div id="total-display" style="display:none;">
                <div class="total-label">Montant estimé</div>
                <div class="total-val" id="totalVal">—</div>
                <div class="total-detail" id="totalDetail"></div>
            </div>

            <button type="submit" class="btn btn-primary" style="width:100%;padding:0.8rem;font-size:1rem;margin-top:0.5rem;">
                ✅ Confirmer la réservation
            </button>
            <a href="${pageContext.request.contextPath}/detail_bien?id=${bien.id}" class="btn btn-outline" style="width:100%;text-align:center;padding:0.7rem;margin-top:0.6rem;display:block;">
                ← Retour
            </a>
        </form>
    </div>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
<script>
const prixParJour = ${bien.prixParJour};
const today = new Date().toISOString().split('T')[0];
document.getElementById('dateDebut').min = today;
document.getElementById('dateFin').min = today;

function calculerTotal() {
    const d = document.getElementById('dateDebut').value;
    const f = document.getElementById('dateFin').value;
    const div = document.getElementById('total-display');
    if (d && f) {
        const jours = Math.ceil((new Date(f) - new Date(d)) / 86400000);
        if (jours > 0) {
            const total = jours * prixParJour;
            document.getElementById('totalVal').textContent = total.toFixed(2) + ' DT';
            document.getElementById('totalDetail').textContent = jours + ' jour(s) × ' + prixParJour + ' DT';
            div.style.display = 'block';
        } else {
            div.style.display = 'none';
        }
    }
}

function valider() {
    const d = new Date(document.getElementById('dateDebut').value);
    const f = new Date(document.getElementById('dateFin').value);
    if (f <= d) {
        alert('La date de fin doit être après la date de début.');
        return false;
    }
    return true;
}
</script>
</body>
</html>
