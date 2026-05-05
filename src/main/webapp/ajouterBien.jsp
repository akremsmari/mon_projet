<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<%-- Access control --%>
<c:if test="${sessionScope.role != 'AGENT' and sessionScope.role != 'ADMIN'}">
    <c:redirect url="/login.jsp"/>
</c:if>
<style>
    .form-wrap { max-width: 700px; margin: 2.5rem auto; padding: 0 1.5rem; }
    .form-card { background: #fff; border-radius: 10px; padding: 2rem; box-shadow: 0 2px 20px rgba(0,0,0,0.08); }
    .preview-img { width: 100%; height: 180px; object-fit: cover; border-radius: 6px; margin-top: 0.5rem; border: 1px solid #eee; display: none; }
</style>

<div class="form-wrap">
    <div class="page-title">Ajouter un véhicule</div>
    <div class="form-card">
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/ajouterBien" method="post">
            <div class="form-row">
                <div class="form-group">
                    <label>Marque *</label>
                    <input type="text" name="marque" placeholder="Ex: Renault" required>
                </div>
                <div class="form-group">
                    <label>Modèle *</label>
                    <input type="text" name="modele" placeholder="Ex: Clio" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Année *</label>
                    <input type="number" name="annee" min="1990" max="2030" value="2023" required>
                </div>
                <div class="form-group">
                    <label>Nombre de places *</label>
                    <input type="number" name="nbPlaces" min="1" max="9" value="5" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Carburant *</label>
                    <select name="carburant" required>
                        <option value="">-- Sélectionner --</option>
                        <option value="Essence">Essence</option>
                        <option value="Diesel">Diesel</option>
                        <option value="Électrique">Électrique</option>
                        <option value="Hybride">Hybride</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Transmission *</label>
                    <select name="transmission" required>
                        <option value="">-- Sélectionner --</option>
                        <option value="Manuelle">Manuelle</option>
                        <option value="Automatique">Automatique</option>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Prix par jour (DT) *</label>
                    <input type="number" name="prixParJour" step="0.5" min="0" placeholder="0.00" required>
                </div>
                <div class="form-group">
                    <label>Disponibilité *</label>
                    <select name="disponible" required>
                        <option value="true">Disponible</option>
                        <option value="false">Indisponible</option>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label>URL de l'image</label>
                <input type="url" name="imageUrl" id="imgUrl" placeholder="https://..." oninput="previewImg(this)">
                <img id="imgPreview" class="preview-img" alt="Aperçu">
            </div>
            <div class="form-group">
                <label>Description</label>
                <textarea name="description" rows="3" placeholder="Caractéristiques, options, état..."></textarea>
            </div>
            <div style="display:flex;gap:1rem;">
                <button type="submit" class="btn btn-primary">➕ Ajouter le véhicule</button>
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
