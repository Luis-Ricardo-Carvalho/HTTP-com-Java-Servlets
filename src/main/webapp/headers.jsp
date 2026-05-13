<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Análise de Cabeçalhos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container py-5">
    <h2><span class="badge bg-secondary">GET</span> Detalhes da Requisição</h2>
    <hr>
    <p><strong>Seu IP:</strong> ${ip}</p>
    <p><strong>Protocolo:</strong> ${protocol}</p>

    <h4 class="mt-4">Todos os Headers Recebidos:</h4>
    <table class="table table-sm table-bordered mt-3">
        <thead class="table-light">
            <tr><th>Chave (Header)</th><th>Valor</th></tr>
        </thead>
        <tbody>
            <c:forEach var="entry" items="${headers}">
                <tr>
                    <td class="fw-bold">${entry.key}</td>
                    <td>${entry.value}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
    <a href="index.jsp" class="btn btn-outline-secondary mt-3">Voltar</a>
</body>
</html>