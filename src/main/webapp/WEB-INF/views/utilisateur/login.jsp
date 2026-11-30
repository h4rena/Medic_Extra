<%@ page pageEncoding="UTF-8" contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Connexion - Medic</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css">
</head>
<body>
<%@ include file="/WEB-INF/views/layout/navbar.jsp" %>
<div class="content">
    <div class="card">
        <h2>Connexion</h2>
        <p class="muted">${message}</p>
        <form method="post" action="${pageContext.request.contextPath}/url/login">
            <div class="field">
                <label for="login">Login</label>
                <input id="login" type="text" name="login" value="medecin">
            </div>
            <div class="field">
                <label for="mot_de_passe">Mot de passe</label>
                <input id="mot_de_passe" type="password" name="mot_de_passe" value="medecin">
            </div>
            <div class="actions">
                <button type="submit">Se connecter</button>
            </div>
        </form>
        <p class="muted">Comptes de test : <b>admin/admin</b>, <b>medecin/medecin</b> et <b>patient/patient</b>.</p>
    </div>
</div>
</body>
</html>
