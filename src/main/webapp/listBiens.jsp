<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<style>
    .hero {
        background: var(--noir);
        color: var(--blanc);
        padding: 3rem 2rem;
        text-align: center;
    }
    .hero h1 { font-family: 'Syne', sans-serif; font-size: 2.8rem; font-weight: 800; }
    .hero h1 span { color: var(--or); }
    .hero p { opacity: 0.7; margin-top: 0.5rem; font-size: 1rem; }
    .filter-bar {
        background: #fff;
        border-bottom: 2px solid #eee;
        padding: 1rem 2rem;
        display: flex;
        gap: 1rem;
        flex-wrap: wrap;
        align-items: flex-end;
        justify-content: center;
        position: sticky;
        top: 64px;
        z-index: 50;
        box-shadow: 0 2px 10px rgba(0,0,0,0.05);
    }
    .filter-bar select, .filter-bar input {
        padding: 0.45rem 0.8rem;
        border: 1.5px solid #ddd;
        border-radius: 4px;
        font-family: 'DM Sans', sans-serif;
        font-size: 0.85rem;
        background: #fff;
        min-width: 130px;
    }
    .filter-bar input:focus, .filter-bar select:focus { outline: none; border-color: var(--or); }
    .filter-bar .btn { padding: 0.45rem 1.2rem; font-size: 0.85rem; }
    .grid-biens {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
        gap: 1.5rem;
        padding: 2rem;
        max-width: 1300px;
        margin: 0 auto;
    }
    .bien-card {
        background: #fff;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 2px 12px rgba(0,0,0,0.08);
        transition: transform 0.2s, box-shadow 0.2s;
    }
    .bien-card:hover { transform: translateY(-4px); box-shadow: 0 8px 30px rgba(0,0,0,0.13); }
    .bien-img {
        width: 100%;
        height: 180px;
        object-fit: cover;
        background: #eee;
    }
    .bien-img-placeholder {
        width: 100%;
        height: 180px;
        background: linear-gradient(135deg, #1a1a1a, #333);
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 3rem;
        color: var(--or);
    }
    .bien-body { padding: 1rem 1.2rem; }
    .bien-marque {
        font-family: 'Syne', sans-serif;
        font-weight: 700;
        font-size: 1.1rem;
    }
    .bien-modele { color: var(--gris-clair); font-size: 0.85rem; margin-bottom: 0.6rem; }
    .bien-specs {
        display: flex;
        gap: 0.5rem;
        flex-wrap: wrap;
        margin-bottom: 0.8rem;
    }
    .spec-tag {
        background: #f5f3ee;
        padding: 0.2rem 0.5rem;
        border-radius: 3px;
        font-size: 0.75rem;
        color: var(--gris-clair);
        font-weight: 500;
    }
    .bien-footer {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 0.8rem 1.2rem;
        border-top: 1px solid #f0f0f0;
    }
    .prix { font-family: 'Syne', sans-serif; font-size: 1.2rem; font-weight: 700; }
    .prix span { font-size: 0.75rem; font-weight: 400; color: var(--gris-clair); }
    .empty { text-align: center; padding: 4rem 2rem; color: var(--gris-clair); }
    .empty-icon { font-size: 4rem; margin-bottom: 1rem; }
    .admin-actions { display: flex; gap: 0.4rem; padding: 0.8rem 1.2rem; background: #fafafa; border-top: 1px solid #eee; }
</style>

<div class="hero">
    <h1>Nos <span>Véhicules</span> disponibles</h1>
    <p>Trouvez le véhicule idéal pour votre prochain voyage</p>
</div>

<form action="${pageContext.request.contextPath}/listBiens" method="get">
<div class="filter-bar">
    <input type="text" name="marque" placeholder="🔍 Marque..." value="${param.marque}">
    <select name="carburant">
        <option value="">Carburant</option>
        <option value="Essence" ${param.carburant=='Essence'?'selected':''}>Essence</option>
        <option value="Diesel" ${param.carburant=='Diesel'?'selected':''}>Diesel</option>
        <option value="Électrique" ${param.carburant=='Électrique'?'selected':''}>Électrique</option>
        <option value="Hybride" ${param.carburant=='Hybride'?'selected':''}>Hybride</option>
    </select>
    <select name="transmission">
        <option value="">Transmission</option>
        <option value="Manuelle" ${param.transmission=='Manuelle'?'selected':''}>Manuelle</option>
        <option value="Automatique" ${param.transmission=='Automatique'?'selected':''}>Automatique</option>
    </select>
    <input type="number" name="prixMax" placeholder="Prix max (DT/j)" value="${param.prixMax}" min="0" style="max-width:160px;">
    <select name="disponible">
        <option value="">Disponibilité</option>
        <option value="true" ${param.disponible=='true'?'selected':''}>Disponible</option>
        <option value="false" ${param.disponible=='false'?'selected':''}>Indisponible</option>
    </select>
    <button type="submit" class="btn btn-primary">Filtrer</button>
    <a href="${pageContext.request.contextPath}/listBiens" class="btn btn-outline">Réinitialiser</a>
</div>
</form>

<div class="grid-biens">
    <c:choose>
        <c:when test="${empty listeBiens}">
            <div class="empty" style="grid-column:1/-1;">
                <div class="empty-icon">🚗</div>
                <p>Aucun véhicule trouvé pour ces critères.</p>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach var="b" items="${listeBiens}">
            <div class="bien-card">
                <c:choose>
                    <c:when test="${not empty b.imageUrl}">
                        <img src="${b.imageUrl}" alt="${b.marque} ${b.modele}" class="bien-img">
                    </c:when>
                    <c:otherwise>
                        <div class="bien-img-placeholder">🚗</div>
                    </c:otherwise>
                </c:choose>
                <div class="bien-body">
                    <div class="bien-marque">${b.marque} ${b.modele}</div>
                    <div class="bien-modele">${b.annee} &bull; ${b.nbPlaces} places</div>
                    <div class="bien-specs">
                        <span class="spec-tag">⛽ ${b.carburant}</span>
                        <span class="spec-tag">⚙️ ${b.transmission}</span>
                        <c:choose>
                            <c:when test="${b.disponible}">
                                <span class="badge badge-dispo">✓ Disponible</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge badge-indispo">✗ Indisponible</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                <div class="bien-footer">
                    <div class="prix"><fmt:formatNumber value="${b.prixParJour}" maxFractionDigits="0"/> DT<span>/jour</span></div>
                    <a href="${pageContext.request.contextPath}/detail_bien?id=${b.id}" class="btn btn-dark" style="font-size:0.8rem;padding:0.4rem 0.9rem;">Voir</a>
                </div>
                <c:if test="${sessionScope.role == 'AGENT' or sessionScope.role == 'ADMIN'}">
                <div class="admin-actions">
                    <a href="${pageContext.request.contextPath}/modifierBien?id=${b.id}" class="btn btn-outline" style="font-size:0.75rem;padding:0.3rem 0.7rem;">✏️ Modifier</a>
                    <a href="${pageContext.request.contextPath}/supprimerBien?id=${b.id}" class="btn btn-danger" style="font-size:0.75rem;padding:0.3rem 0.7rem;"
                       onclick="return confirm('Supprimer ce véhicule ?')">🗑️ Supprimer</a>
                </div>
                </c:if>
            </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
</body>
</html>
