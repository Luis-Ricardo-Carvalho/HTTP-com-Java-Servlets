<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Análise de Cabeçalhos - Dados HTTP</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { padding-top: 30px; font-family: sans-serif; }
        .info-box { border: 1px solid #ccc; padding: 20px; }
        h3 { font-size: 1.2rem; margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 5px; }
    </style>
</head>
<body>

<div class="container">
    <div class="info-box">
        <h3>Detalhes da Requisição (HTTP GET)</h3>
        
        <div class="mb-3 small">
            <div><strong>IP do Cliente:</strong> ${ip}</div>
            <div><strong>Protocolo Utilizado:</strong> ${protocol}</div>
        </div>

        <h4 class="fs-6 fw-bold mt-4 mb-2">Cabeçalhos (Headers) Detectados:</h4>
        
        <table class="table table-sm table-bordered mt-2">
            <thead class="table-light">
                <tr>
                    <th style="width: 30%;">Chave</th>
                    <th>Valor</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="entry" items="${headers}">
                    <tr>
                        <td class="fw-bold small text-secondary">${entry.key}</td>
                        <td class="small text-break">${entry.value}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        
        <hr>
        <a href="index.jsp" class="btn btn-sm btn-secondary">Voltar ao Painel</a>
    </div>
</div>

</body>
</html>