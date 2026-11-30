<%@ page pageEncoding="UTF-8" contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Medic</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css">
</head>
<body>
<%@ include file="/WEB-INF/views/layout/navbar.jsp" %>
<div class="content">
    <div class="card">
        <h1>${message}</h1>
        <div class="actions">
            <a class="btn" href="${pageContext.request.contextPath}/login.jsp">Connexion</a>
            <a class="btn secondary" href="${pageContext.request.contextPath}/url/logout">Déconnexion</a>
        </div>
        <h2>Raccourcis</h2>
        <div class="actions">
            <%-- <a class="btn secondary" href="${pageContext.request.contextPath}/url/hello">/url/hello</a>
            <a class="btn secondary" href="${pageContext.request.contextPath}/url/db/test">/url/db/test</a>
            <a class="btn secondary" href="${pageContext.request.contextPath}/url/profil">/url/profil</a>
            <a class="btn secondary" href="${pageContext.request.contextPath}/url/admin">/url/admin</a> --%>
            <a class="btn secondary" href="${pageContext.request.contextPath}/url/patients">/url/patients</a>
            <a class="btn secondary" href="${pageContext.request.contextPath}/url/api/patients">/url/api/patients</a>
            <%-- <a class="btn secondary" href="${pageContext.request.contextPath}/url/mon-dossier">/url/mon-dossier</a> --%>
        </div>
    </div>
</div>
</body>
</html>
