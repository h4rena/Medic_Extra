<%@ page pageEncoding="UTF-8" import="java.nio.file.Files,java.nio.file.Path" %><%
    String qrPath = (String) request.getAttribute("qrPath");
    if (qrPath == null) {
        response.sendError(404);
        return;
    }

    Path fichier = Path.of(qrPath);
    if (!Files.exists(fichier)) {
        response.sendError(404);
        return;
    }

    response.setContentType("image/jpeg");
    response.setHeader("Content-Disposition", "inline; filename=\"" + fichier.getFileName() + "\"");
    Files.copy(fichier, response.getOutputStream());
%>
