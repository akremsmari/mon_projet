<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<style>
    body { display: flex; flex-direction: column; min-height: 100vh; }
    .login-wrap {
        flex: 1;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 3rem 1rem;
        background: linear-gradient(135deg, #0a0a0a 0%, #1a1a1a 50%, #0a0a0a 100%);
    }
    .login-box {
        background: var(--blanc);
        border-radius: 10px;
        padding: 2.5rem 2rem;
        width: 100%;
        max-width: 420px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.5);
    }
    .login-title {
        font-family: 'Syne', sans-serif;
        font-size: 1.8rem;
        font-weight: 800;
        margin-bottom: 0.3rem;
    }
    .login-sub { color: var(--gris-clair); font-size: 0.9rem; margin-bottom: 2rem; }
    .login-box .btn { width: 100%; text-align: center; padding: 0.8rem; font-size: 1rem; margin-top: 0.5rem; }
    .login-footer { text-align: center; margin-top: 1.5rem; font-size: 0.9rem; color: var(--gris-clair); }
    .login-footer a { color: var(--or); font-weight: 600; text-decoration: none; }
    .divider { display: flex; align-items: center; gap: 1rem; margin: 1.2rem 0; color: #bbb; font-size: 0.8rem; }
    .divider::before, .divider::after { content: ''; flex: 1; height: 1px; background: #ddd; }
</style>

<div class="login-wrap">
    <div class="login-box">
        <div class="login-title">Bienvenue 👋</div>
        <div class="login-sub">Connectez-vous à votre compte AutoLoc</div>

        <c:if test="${not empty param.success}">
            <div class="alert alert-success">${param.success}</div>
        </c:if>
        <c:if test="${error != null}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label>Adresse email</label>
                <input type="email" name="email" placeholder="vous@exemple.com" required autocomplete="email">
            </div>
            <div class="form-group">
                <label>Mot de passe</label>
                <input type="password" name="motDePasse" placeholder="••••••••" required>
            </div>
            <button type="submit" class="btn btn-primary">Se connecter</button>
        </form>

        <div class="divider">ou</div>
        <div class="login-footer">
            Pas encore de compte ? <a href="${pageContext.request.contextPath}/inscription">Créer un compte</a>
        </div>
    </div>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
</body>
</html>
