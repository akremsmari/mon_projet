<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<%@include file="header.jsp"%>
<body>
<c:if test="${sessionScope.role != 'ADMIN'}">
    <c:redirect url="/login.jsp"/>
</c:if>

<div class="container">
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:1.5rem;">
        <div class="page-title" style="margin-bottom:0;">Gestion des Agents</div>
        <a href="${pageContext.request.contextPath}/ajouterAgent" class="btn btn-primary">➕ Ajouter un agent</a>
    </div>

    <c:if test="${not empty errorMessage}">
        <div class="alert alert-error">${errorMessage}</div>
    </c:if>

    <div class="card">
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Nom & Prénom</th>
                    <th>Email</th>
                    <th>Téléphone</th>
                    <th>Statut</th>
                    <th>Créé le</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty agents}">
                        <tr><td colspan="7" style="text-align:center;color:var(--gris-clair);padding:2rem;">Aucun agent enregistré.</td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="a" items="${agents}">
                        <tr>
                            <td><strong>#${a.id}</strong></td>
                            <td><strong>${a.prenom} ${a.nom}</strong></td>
                            <td>${a.email}</td>
                            <td>${a.telephone}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${a.actif}"><span class="badge badge-confirmee">✓ Actif</span></c:when>
                                    <c:otherwise><span class="badge badge-annulee">✗ Inactif</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td style="font-size:0.82rem;color:var(--gris-clair);">${a.dateCreation}</td>
                            <td>
                                <div style="display:flex;gap:0.4rem;">
                                    <a href="${pageContext.request.contextPath}/modifierAgent?id=${a.id}" class="btn btn-outline" style="font-size:0.8rem;padding:0.3rem 0.7rem;">✏️</a>
                                    <a href="${pageContext.request.contextPath}/supprimerAgent?id=${a.id}" class="btn btn-danger" style="font-size:0.8rem;padding:0.3rem 0.7rem;"
                                       onclick="return confirm('Supprimer cet agent ?')">🗑️</a>
                                </div>
                            </td>
                        </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>
</div>

<footer>&copy; 2026 AutoLoc – Tous droits réservés</footer>
</body>
</html>
