<%@ page pageEncoding="UTF-8" contentType="text/html;charset=UTF-8" %>
<%@ page import="main.java.medic.model.Patient" %>
<html>
<head>
    <title>Mon dossier</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css">
</head>
<body>
<%@ include file="/WEB-INF/views/layout/navbar.jsp" %>
<div class="content">
    <div class="card">
        <h2>Mon dossier</h2>
        <%
            Patient p = (Patient) request.getAttribute("patient");
            if (p == null) {
        %>
        <p>Aucun dossier patient associé à ce compte.</p>
        <%
            } else {
        %>
        <table>
            <tr><th>ID</th><td><%= p.getId_patient() %></td></tr>
            <tr><th>Nom</th><td><%= p.getNom() %></td></tr>
            <tr><th>Prénom</th><td><%= p.getPrenom() %></td></tr>
            <tr><th>Contact</th><td><%= p.getContact() == null ? "" : p.getContact() %></td></tr>
            <tr><th>Email</th><td><%= p.getEmail() == null ? "" : p.getEmail() %></td></tr>
        </table>
        <%
            }
        %>
        <div class="actions">
            <a class="btn secondary" href="${pageContext.request.contextPath}/url/accueil">Accueil</a>
        </div>
    </div>
</div>
</body>
</html>
