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
    .form-wrap { max-width: 520px; margin: 2.5rem auto; padding: 0 1.5rem; }
    .form-card { background: #fff; border-radius: 10px; padding: 2rem; box-shadow: 0 2px 20px rgba(0,0,0,0.08); }
    .hint { font-size: 0.78rem; color: var(--gris-clair); margin-top: 0.25rem; }
    .section-sep {
        border: none;
        border-top: 2px dashed #eee;
        margin: 1.5rem 0;
    }
    .section-label {
        font-family: 'Syne', sans-serif;
        font-size: 0.85rem;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 1px;
        color: var(--gris-clair);
        margin-bottom: 1rem;
    }
</style>

<div class="form-wrap">
    <div class="page-title">Modifier mon profil</div>
    <div class="form-card">
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/modifier_profil" method="post">
            <div class="section-label">Informations personnelles</div>
            <div class="form-row">
                <div class="form-group">
                    <label>Nom *</label>
                    <input type="text" name="nom" value="${sessionScope.client.nom}" required>
                </div>
                <div class="form-group">
                    <label>Prénom *</label>
                    <input type="text" name="prenom" value="${sessionScope.client.prenom}" required>
                </div>
            </div>
            <div class="form-group">
                <label>Téléphone</label>
                <input type="tel" name="telephone" value="${sessionScope.client.telephone}">
            </div>

            <hr class="section-sep">
            <div class="section-label">Changer le mot de passe</div>
            <div class="form-group">
                <label>Nouveau mot de passe</label>
                <input type="password" name="motDePasse" id="mdp" placeholder="••••••••" minlength="6">
                <div class="hint">Laisser vide pour conserver le mot de passe actuel.</div>
            </div>
            <div class="form-group">
                <label>Confirmer le mot de passe</label>
                <input type="password" id="mdpConfirm" placeholder="••••••••">
            </div>

            <div style="display:flex;gap:1rem;margin-top:0.5rem;">
                <button type="submit" class="btn btn-primary" onclick="return valider()">💾 Enregistrer</button>
                <a href="${pageContext.request.contextPath}/mon_profil.jsp" class="btn btn-outline">Annuler</a>
            </div>
        </form>
    </div>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
<script>
function valider() {
    const mdp = document.getElementById('mdp').value;
    const conf = document.getElementById('mdpConfirm').value;
    if (mdp && mdp !== conf) {
        alert('Les mots de passe ne correspondent pas.');
        return false;
    }
    return true;
}
</script>
</body>
</html>
