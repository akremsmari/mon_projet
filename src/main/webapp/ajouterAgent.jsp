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
    .form-wrap { max-width: 550px; margin: 2.5rem auto; padding: 0 1.5rem; }
    .form-card { background: #fff; border-radius: 10px; padding: 2rem; box-shadow: 0 2px 20px rgba(0,0,0,0.08); }
</style>

<div class="form-wrap">
    <div class="page-title">Ajouter un agent</div>
    <div class="form-card">
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">${errorMessage}</div>
        </c:if>
        <form action="${pageContext.request.contextPath}/ajouterAgent" method="post" onsubmit="return valider()">
            <div class="form-row">
                <div class="form-group">
                    <label>Nom *</label>
                    <input type="text" name="nom" placeholder="Dupont" required>
                </div>
                <div class="form-group">
                    <label>Prénom *</label>
                    <input type="text" name="prenom" placeholder="Marie" required>
                </div>
            </div>
            <div class="form-group">
                <label>Email *</label>
                <input type="email" name="email" placeholder="agent@autoloc.tn" required>
            </div>
            <div class="form-group">
                <label>Téléphone</label>
                <input type="tel" name="telephone" placeholder="+216 XX XXX XXX">
            </div>
            <div class="form-group">
                <label>Mot de passe *</label>
                <input type="password" name="motDePasse" id="mdp" placeholder="••••••••" required minlength="6">
            </div>
            <div style="display:flex;gap:1rem;">
                <button type="submit" class="btn btn-primary">➕ Créer l'agent</button>
                <a href="${pageContext.request.contextPath}/agentList" class="btn btn-outline">Annuler</a>
            </div>
        </form>
    </div>
</div>
<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
<script>
function valider() {
    const mdp = document.getElementById('mdp').value;
    if (mdp.length < 6) { alert('Le mot de passe doit comporter au moins 6 caractères.'); return false; }
    return true;
}
</script>
</body>
</html>
