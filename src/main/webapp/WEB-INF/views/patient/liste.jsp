<%@ page pageEncoding="UTF-8" contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="main.java.medic.model.Patient" %>
<html>
<head>
    <title>Liste des patients</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css">
</head>
<body>
<%@ include file="/WEB-INF/views/layout/navbar.jsp" %>
<div class="content">
    <div class="card">
        <h2>Liste des patients</h2>
        <div class="actions">
            <a class="btn" href="${pageContext.request.contextPath}/url/patient">Nouveau patient</a>
        </div>
        <table>
            <tr>
                <th>ID</th>
                <th>Nom</th>
                <th>Prénom</th>
                <th>Contact</th>
                <th>Email</th>
                <th>Actions</th>
            </tr>
            <%
                List<Patient> patients = (List<Patient>) request.getAttribute("patients");
                if (patients != null) {
                    for (Patient p : patients) {
            %>
            <tr>
                <td><%= p.getId_patient() %></td>
                <td><%= p.getNom() %></td>
                <td><%= p.getPrenom() %></td>
                <td><%= p.getContact() == null ? "" : p.getContact() %></td>
                <td><%= p.getEmail() == null ? "" : p.getEmail() %></td>
                <td>
                    <a class="btn secondary" href="${pageContext.request.contextPath}/url/patient?id=<%= p.getId_patient() %>">Modifier</a>
                    <a class="btn secondary" href="${pageContext.request.contextPath}/url/patient/qr?id=<%= p.getId_patient() %>" target="_blank" rel="noopener">Voir QR</a>
                    <form class="inline" method="post" action="${pageContext.request.contextPath}/url/patient/delete">
                        <input type="hidden" name="id" value="<%= p.getId_patient() %>">
                        <button class="danger" type="submit">Supprimer</button>
                    </form>
                </td>
            </tr>
            <%
                    }
                }
            %>
        </table>
    </div>
</div>
</body>
</html>
