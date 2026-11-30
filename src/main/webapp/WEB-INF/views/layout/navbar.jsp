<%@ page pageEncoding="UTF-8" %>
<aside class="sidebar">
    <h1>Medic</h1>
    <%
        main.java.model.Session appSession =
                (main.java.model.Session) application.getAttribute("session");
        Object user = appSession == null ? null : appSession.get("user");
        if (user != null) {
    %>
    <p class="user">Connecté : <%= user %></p>
    <%
        }
    %>
    <nav>
        <%
            if (user == null) {
        %>
        <a href="${pageContext.request.contextPath}/login.jsp">Connexion</a>
        <%
            } else {
        %>
        <a href="${pageContext.request.contextPath}/url/accueil">Accueil</a>
        <a href="${pageContext.request.contextPath}/url/patients">Patients</a>
        <a href="${pageContext.request.contextPath}/url/patient">Nouveau patient</a>
        <%-- <a href="${pageContext.request.contextPath}/url/mon-dossier">Mon dossier</a> --%>
        <%-- <a href="${pageContext.request.contextPath}/url/profil">Profil</a> --%>
        <%-- <a href="${pageContext.request.contextPath}/url/admin">Admin</a> --%>
        <%-- <a href="${pageContext.request.contextPath}/url/api/patients">API patients</a> --%>
        <%-- <a href="${pageContext.request.contextPath}/url/db/test">DB test</a> --%>
        <a href="${pageContext.request.contextPath}/url/logout">Deconnexion</a>
        <%
            }
        %>
    </nav>
</aside>
