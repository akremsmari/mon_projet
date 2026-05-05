<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AutoLoc – <c:choose><c:when test="${not empty param.title}">${param.title}</c:when><c:otherwise>Location de Véhicules</c:otherwise></c:choose></title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        :root {
            --noir: #0a0a0a;
            --blanc: #f5f3ee;
            --or: #c9a84c;
            --or-clair: #e8c97a;
            --gris: #2a2a2a;
            --gris-clair: #4a4a4a;
            --danger: #c0392b;
            --succes: #27ae60;
            --warning: #e67e22;
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'DM Sans', sans-serif;
            background: var(--blanc);
            color: var(--noir);
            min-height: 100vh;
        }
        nav {
            background: var(--noir);
            padding: 0 2rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            height: 64px;
            position: sticky;
            top: 0;
            z-index: 100;
            border-bottom: 2px solid var(--or);
        }
        .nav-logo {
            font-family: 'Syne', sans-serif;
            font-weight: 800;
            font-size: 1.4rem;
            color: var(--or);
            text-decoration: none;
            letter-spacing: 2px;
        }
        .nav-logo span { color: var(--blanc); }
        .nav-links { display: flex; align-items: center; gap: 1.5rem; }
        .nav-links a {
            color: var(--blanc);
            text-decoration: none;
            font-size: 0.85rem;
            font-weight: 500;
            letter-spacing: 0.5px;
            transition: color 0.2s;
            opacity: 0.8;
        }
        .nav-links a:hover { color: var(--or); opacity: 1; }
        .nav-btn {
            background: var(--or);
            color: var(--noir) !important;
            padding: 0.4rem 1rem;
            border-radius: 4px;
            font-weight: 600 !important;
            opacity: 1 !important;
        }
        .nav-btn:hover { background: var(--or-clair) !important; }
        .nav-user {
            color: var(--or);
            font-size: 0.8rem;
            font-weight: 500;
        }
        .container { max-width: 1200px; margin: 0 auto; padding: 2rem; }
        .page-title {
            font-family: 'Syne', sans-serif;
            font-weight: 800;
            font-size: 2rem;
            margin-bottom: 1.5rem;
            color: var(--noir);
            border-left: 4px solid var(--or);
            padding-left: 1rem;
        }
        .btn {
            display: inline-block;
            padding: 0.6rem 1.4rem;
            border-radius: 4px;
            font-family: 'DM Sans', sans-serif;
            font-weight: 500;
            font-size: 0.9rem;
            text-decoration: none;
            cursor: pointer;
            border: none;
            transition: all 0.2s;
        }
        .btn-primary { background: var(--or); color: var(--noir); }
        .btn-primary:hover { background: var(--or-clair); }
        .btn-dark { background: var(--noir); color: var(--blanc); }
        .btn-dark:hover { background: var(--gris); }
        .btn-danger { background: var(--danger); color: #fff; }
        .btn-danger:hover { background: #e74c3c; }
        .btn-success { background: var(--succes); color: #fff; }
        .btn-outline {
            background: transparent;
            border: 1.5px solid var(--noir);
            color: var(--noir);
        }
        .btn-outline:hover { background: var(--noir); color: var(--blanc); }
        .alert {
            padding: 0.8rem 1.2rem;
            border-radius: 4px;
            margin-bottom: 1.2rem;
            font-size: 0.9rem;
            font-weight: 500;
        }
        .alert-error { background: #fdecea; border-left: 4px solid var(--danger); color: var(--danger); }
        .alert-success { background: #eafaf1; border-left: 4px solid var(--succes); color: var(--succes); }
        .card {
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.07);
            overflow: hidden;
        }
        table { width: 100%; border-collapse: collapse; }
        th {
            background: var(--noir);
            color: var(--or);
            font-family: 'Syne', sans-serif;
            font-size: 0.8rem;
            letter-spacing: 1px;
            text-transform: uppercase;
            padding: 0.8rem 1rem;
            text-align: left;
        }
        td { padding: 0.8rem 1rem; border-bottom: 1px solid #eee; font-size: 0.9rem; }
        tr:hover td { background: #fafaf8; }
        .badge {
            display: inline-block;
            padding: 0.2rem 0.6rem;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
        }
        .badge-attente { background: #fef9e7; color: #b7950b; }
        .badge-confirmee { background: #eafaf1; color: #1e8449; }
        .badge-annulee { background: #fdecea; color: var(--danger); }
        .badge-terminee { background: #eaecee; color: #555; }
        .badge-dispo { background: #eafaf1; color: #1e8449; }
        .badge-indispo { background: #fdecea; color: var(--danger); }
        form label {
            display: block;
            font-size: 0.8rem;
            font-weight: 600;
            margin-bottom: 0.3rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: var(--gris-clair);
        }
        form input, form select, form textarea {
            width: 100%;
            padding: 0.6rem 0.9rem;
            border: 1.5px solid #ddd;
            border-radius: 4px;
            font-family: 'DM Sans', sans-serif;
            font-size: 0.95rem;
            transition: border-color 0.2s;
            background: #fff;
        }
        form input:focus, form select:focus, form textarea:focus {
            outline: none;
            border-color: var(--or);
        }
        .form-group { margin-bottom: 1.2rem; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 1.2rem; }
        footer {
            background: var(--noir);
            color: var(--blanc);
            text-align: center;
            padding: 1.5rem;
            margin-top: 4rem;
            font-size: 0.85rem;
            opacity: 0.7;
        }
    </style>
</head>
<nav>
    <a href="${pageContext.request.contextPath}/listBiens" class="nav-logo">AUTO<span>LOC</span></a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/listBiens">Catalogue</a>
        <c:choose>
            <c:when test="${sessionScope.role == 'ADMIN'}">
                <a href="${pageContext.request.contextPath}/agentList">Agents</a>
                <a href="${pageContext.request.contextPath}/reservations_filtrees">Réservations</a>
                <span class="nav-user">👑 ${sessionScope.client.prenom}</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn-danger btn" style="padding:0.3rem 0.8rem;font-size:0.8rem;">Déconnexion</a>
            </c:when>
            <c:when test="${sessionScope.role == 'AGENT'}">
                <a href="${pageContext.request.contextPath}/ajouterBien">+ Bien</a>
                <a href="${pageContext.request.contextPath}/reservations_en_attente">En attente</a>
                <a href="${pageContext.request.contextPath}/reservations_filtrees">Réservations</a>
                <span class="nav-user">🔧 ${sessionScope.agent.prenom}</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn-danger btn" style="padding:0.3rem 0.8rem;font-size:0.8rem;">Déconnexion</a>
            </c:when>
            <c:when test="${sessionScope.client != null}">
                <a href="${pageContext.request.contextPath}/mes_reservations">Mes réservations</a>
                <a href="${pageContext.request.contextPath}/mon_profil.jsp">Mon profil</a>
                <span class="nav-user">👤 ${sessionScope.client.prenom}</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn-danger btn" style="padding:0.3rem 0.8rem;font-size:0.8rem;">Déconnexion</a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/inscription">Inscription</a>
                <a href="${pageContext.request.contextPath}/login" class="nav-btn">Connexion</a>
            </c:otherwise>
        </c:choose>
    </div>
</nav>
