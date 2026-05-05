<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<style>
    body { display: flex; flex-direction: column; min-height: 100vh; }
    .reg-wrap {
        flex: 1;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 3rem 1rem;
        background: linear-gradient(135deg, #0a0a0a 0%, #1a1a1a 50%, #0a0a0a 100%);
    }
    .reg-box {
        background: var(--blanc);
        border-radius: 10px;
        padding: 2.5rem 2rem;
        width: 100%;
        max-width: 480px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.5);
    }
    .reg-title { font-family: 'Syne', sans-serif; font-size: 1.8rem; font-weight: 800; margin-bottom: 0.3rem; }
    .reg-sub { color: var(--gris-clair); font-size: 0.9rem; margin-bottom: 2rem; }
    .reg-box .btn { width: 100%; text-align: center; padding: 0.8rem; font-size: 1rem; margin-top: 0.5rem; }
    .reg-footer { text-align: center; margin-top: 1.5rem; font-size: 0.9rem; color: var(--gris-clair); }
    .reg-footer a { color: var(--or); font-weight: 600; text-decoration: none; }
</style>

<div class="reg-wrap">
    <div class="reg-box">
        <div class="reg-title">Créer un compte</div>
        <div class="reg-sub">Rejoignez AutoLoc en quelques secondes</div>

        <c:if test="${error != null}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/inscription" method="post" onsubmit="return valider()">
            <div class="form-row">
                <div class="form-group">
                    <label>Nom</label>
                    <input type="text" name="nom" placeholder="Dupont" required>
                </div>
                <div class="form-group">
                    <label>Prénom</label>
                    <input type="text" name="prenom" placeholder="Jean" required>
                </div>
            </div>
            <div class="form-group">
                <label>Adresse email</label>
                <input type="email" name="email" placeholder="vous@exemple.com" required>
            </div>
            <div class="form-group">
                <label>Téléphone</label>
                <input type="tel" name="telephone" placeholder="+216 XX XXX XXX">
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Mot de passe</label>
                    <input type="password" name="motDePasse" id="mdp" placeholder="••••••••" required minlength="6">
                </div>
                <div class="form-group">
                    <label>Confirmer</label>
                    <input type="password" name="confirmMotDePasse" id="mdpConfirm" placeholder="••••••••" required>
                </div>
            </div>
            <button type="submit" class="btn btn-primary">Créer mon compte</button>
        </form>

        <div class="reg-footer">
            Déjà un compte ? <a href="${pageContext.request.contextPath}/login">Se connecter</a>
        </div>
    </div>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>

<script>
function valider() {
    const mdp = document.getElementById('mdp').value;
    const conf = document.getElementById('mdpConfirm').value;
    if (mdp !== conf) {
        alert('Les mots de passe ne correspondent pas.');
        return false;
    }
    return true;
}
</script>
</body>
</html>
