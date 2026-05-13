<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Sessão e Cookies</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container py-5 text-center">
    <div class="jumbotron shadow p-5 bg-light rounded">
        <h1 class="display-5 text-primary">Controle de Estado</h1>
        <p class="lead">${mensagem}</p>
        <hr class="my-4">
        <p>O servidor utilizou a API de <code>javax.servlet.http.Cookie</code> para persistir seu ID.</p>
        <a class="btn btn-primary btn-lg" href="session" role="button">Simular Nova Visita</a>
        <a class="btn btn-link btn-lg" href="index.jsp" role="button">Voltar</a>
    </div>
</body>
</html>