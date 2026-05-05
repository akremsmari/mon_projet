<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<c:if test="${sessionScope.role != 'AGENT' and sessionScope.role != 'ADMIN'}">
    <c:redirect url="/login.jsp"/>
</c:if>
<style>
    .form-wrap { max-width: 700px; margin: 2.5rem auto; padding: 0 1.5rem; }
    .form-card { background: #fff; border-radius: 10px; padding: 2rem; box-shadow: 0 2px 20px rgba(0,0,0,0.08); }
    .preview-img { width: 100%; height: 180px; object-fit: cover; border-radius: 6px; margin-top: 0.5rem; border: 1px solid #eee; }
</style>

<div class="form-wrap">
    <div class="page-title">Modifier le véhicule</div>
    <div class="form-card">
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">${errorMessage}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/modifierBien" method="post">
            <input type="hidden" name="id" value="${bien.id}">

            <div class="form-row">
                <div class="form-group">
                    <label>Marque *</label>
                    <input type="text" name="marque" value="${bien.marque}" required>
                </div>
                <div class="form-group">
                    <label>Modèle *</label>
                    <input type="text" name="modele" value="${bien.modele}" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Année *</label>
                    <input type="number" name="annee" value="${bien.annee}" min="1990" max="2030" required>
                </div>
                <div class="form-group">
                    <label>Nombre de places *</label>
                    <input type="number" name="nbPlaces" value="${bien.nbPlaces}" min="1" max="9" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Carburant *</label>
                    <select name="carburant" required>
                        <option value="Essence" ${bien.carburant=='Essence'?'selected':''}>Essence</option>
                        <option value="Diesel" ${bien.carburant=='Diesel'?'selected':''}>Diesel</option>
                        <option value="Électrique" ${bien.carburant=='Électrique'?'selected':''}>Électrique</option>
                        <option value="Hybride" ${bien.carburant=='Hybride'?'selected':''}>Hybride</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Transmission *</label>
                    <select name="transmission" required>
                        <option value="Manuelle" ${bien.transmission=='Manuelle'?'selected':''}>Manuelle</option>
                        <option value="Automatique" ${bien.transmission=='Automatique'?'selected':''}>Automatique</option>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Prix par jour (DT) *</label>
                    <input type="number" name="prixParJour" step="0.5" value="${bien.prixParJour}" required>
                </div>
                <div class="form-group">
                    <label>Disponibilité *</label>
                    <select name="disponible" required>
                        <option value="true" ${bien.disponible?'selected':''}>Disponible</option>
                        <option value="false" ${!bien.disponible?'selected':''}>Indisponible</option>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label>URL de l'image</label>
                <input type="url" name="imageUrl" id="imgUrl" value="${bien.imageUrl}" oninput="previewImg(this)">
                <c:if test="${not empty bien.imageUrl}">
                    <img id="imgPreview" class="preview-img" src="${bien.imageUrl}" alt="Aperçu">
                </c:if>
                <c:if test="${empty bien.imageUrl}">
                    <img id="imgPreview" class="preview-img" style="display:none;" alt="Aperçu">
                </c:if>
            </div>
            <div class="form-group">
                <label>Description</label>
                <textarea name="description" rows="3">${bien.description}</textarea>
            </div>
            <div style="display:flex;gap:1rem;">
                <button type="submit" class="btn btn-primary">💾 Enregistrer</button>
                <a href="${pageContext.request.contextPath}/listBiens" class="btn btn-outline">Annuler</a>
            </div>
        </form>
    </div>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
<script>
function previewImg(input) {
    const img = document.getElementById('imgPreview');
    if (input.value) {
        img.src = input.value;
        img.style.display = 'block';
        img.onerror = () => img.style.display = 'none';
    } else {
        img.style.display = 'none';
    }
}
</script>
</body>
</html>
