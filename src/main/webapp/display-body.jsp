<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Corpo da Requisição</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container py-5">
    <div class="card border-success shadow">
        <div class="card-header bg-success text-white">Dados Capturados via POST</div>
        <div class="card-body">
            <p><strong>Nome:</strong> ${nome}</p>
            <p><strong>Email:</strong> ${email}</p>
            <p><strong>Mensagem:</strong> ${mensagem}</p>
            <hr>
            <small class="text-muted text-uppercase">Método utilizado: HTTP POST</small>
        </div>
    </div>
    <a href="index.jsp" class="btn btn-secondary mt-4">Voltar</a>
</body>
</html>