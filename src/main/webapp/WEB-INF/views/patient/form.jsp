<%@ page pageEncoding="UTF-8" contentType="text/html;charset=UTF-8" %>
<%@ page import="main.java.medic.model.Patient" %>
<html>
<head>
    <title>Patient</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css">
</head>
<body>
<%@ include file="/WEB-INF/views/layout/navbar.jsp" %>
<div class="content">
    <div class="card">
        <h2>Fiche patient</h2>
        <%
            Patient p = (Patient) request.getAttribute("patient");
            if (p == null) p = new Patient();
        %>
        <form method="post" action="${pageContext.request.contextPath}/url/patient/save">
            <input type="hidden" name="id_patient" value="<%= p.getId_patient() == null ? "" : p.getId_patient() %>">
            <div class="field">
                <label for="nom">Nom</label>
                <input id="nom" type="text" name="nom" value="<%= p.getNom() == null ? "" : p.getNom() %>">
            </div>
            <div class="field">
                <label for="prenom">Prénom</label>
                <input id="prenom" type="text" name="prenom" value="<%= p.getPrenom() == null ? "" : p.getPrenom() %>">
            </div>
            <div class="field">
                <label for="contact">Contact</label>
                <input id="contact" type="text" name="contact" value="<%= p.getContact() == null ? "" : p.getContact() %>">
            </div>
            <div class="field">
                <label for="email">Email</label>
                <input id="email" type="text" name="email" value="<%= p.getEmail() == null ? "" : p.getEmail() %>">
            </div>
            <div class="actions">
                <button type="submit">Enregistrer</button>
                <a class="btn secondary" href="${pageContext.request.contextPath}/url/patients">Retour à la liste</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>
