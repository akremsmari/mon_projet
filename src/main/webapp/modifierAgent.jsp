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
    .hint { font-size: 0.78rem; color: var(--gris-clair); margin-top: 0.3rem; }
</style>

<div class="form-wrap">
    <div class="page-title">Modifier l'agent</div>
    <div class="form-card">
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">${errorMessage}</div>
        </c:if>
        <form action="${pageContext.request.contextPath}/modifierAgent" method="post">
            <input type="hidden" name="id" value="${agent.id}">
            <div class="form-row">
                <div class="form-group">
                    <label>Nom *</label>
                    <input type="text" name="nom" value="${agent.nom}" required>
                </div>
                <div class="form-group">
                    <label>Prénom *</label>
                    <input type="text" name="prenom" value="${agent.prenom}" required>
                </div>
            </div>
            <div class="form-group">
                <label>Email *</label>
                <input type="email" name="email" value="${agent.email}" required>
            </div>
            <div class="form-group">
                <label>Téléphone</label>
                <input type="tel" name="telephone" value="${agent.telephone}">
            </div>
            <div class="form-group">
                <label>Nouveau mot de passe</label>
                <input type="password" name="motDePasse" placeholder="Laisser vide pour ne pas changer">
                <div class="hint">Laisser vide pour conserver le mot de passe actuel.</div>
            </div>
            <div style="display:flex;gap:1rem;">
                <button type="submit" class="btn btn-primary">💾 Enregistrer</button>
                <a href="${pageContext.request.contextPath}/agentList" class="btn btn-outline">Annuler</a>
            </div>
        </form>
    </div>
</div>
<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
</body>
</html>
