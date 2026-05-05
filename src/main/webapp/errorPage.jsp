<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<style>
    .error-wrap {
        max-width: 600px;
        margin: 5rem auto;
        padding: 0 1.5rem;
        text-align: center;
    }
    .error-code {
        font-family: 'Syne', sans-serif;
        font-size: 6rem;
        font-weight: 800;
        color: var(--or);
        line-height: 1;
        margin-bottom: 0.5rem;
    }
    .error-title {
        font-family: 'Syne', sans-serif;
        font-size: 1.8rem;
        font-weight: 700;
        margin-bottom: 1rem;
    }
    .error-msg {
        background: #fff;
        border-radius: 8px;
        padding: 1rem 1.5rem;
        margin: 1.5rem 0;
        border-left: 4px solid var(--danger);
        text-align: left;
        font-size: 0.9rem;
        color: var(--danger);
        word-break: break-all;
        box-shadow: 0 2px 10px rgba(0,0,0,0.06);
    }
    .error-actions { display: flex; gap: 1rem; justify-content: center; margin-top: 1.5rem; }
</style>

<div class="error-wrap">
    <div class="error-code">⚠️</div>
    <div class="error-title">Une erreur est survenue</div>
    <p style="color:var(--gris-clair);">Quelque chose s'est mal passé. Veuillez réessayer ou contacter l'administrateur.</p>

    <c:if test="${not empty errorMessage}">
        <div class="error-msg">
            <strong>Détail :</strong> ${errorMessage}
        </div>
    </c:if>
    <c:if test="${not empty pageContext.exception}">
        <div class="error-msg">
            <strong>Exception :</strong> ${pageContext.exception.message}
        </div>
    </c:if>

    <div class="error-actions">
        <a href="javascript:history.back()" class="btn btn-outline">← Retour</a>
        <a href="${pageContext.request.contextPath}/listBiens" class="btn btn-primary">🏠 Accueil</a>
    </div>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
</body>
</html>
