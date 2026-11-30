<%@ page contentType="text/html;charset=UTF-8" %>
<%
String cible = (String) request.getAttribute("redirectUrl");
if (cible == null || cible.isBlank()) {
    cible = "/url/patients";
}
if (!cible.startsWith("/")) {
    cible = "/" + cible;
}
response.sendRedirect(request.getContextPath() + cible);
%>