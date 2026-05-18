<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Corpo da Requisição - Dados Recebidos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { padding-top: 30px; font-family: sans-serif; }
        .result-box { border: 1px solid #ccc; padding: 20px; max-width: 600px; }
        h3 { font-size: 1.2rem; margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 5px; }
    </style>
</head>
<body>

<div class="container">
    <div class="result-box">
        <h3>Dados Capturados (HTTP POST)</h3>
        
        <table class="table table-sm table-bordered mt-2">
            <tbody>
                <tr>
                    <td class="fw-bold bg-light" style="width: 30%;">Nome:</td>
                    <td>${nome}</td>
                </tr>
                <tr>
                    <td class="fw-bold bg-light">Email:</td>
                    <td>${email}</td>
                </tr>
                <tr>
                    <td class="fw-bold bg-light">Mensagem:</td>
                    <td>${mensagem}</td>
                </tr>
            </tbody>
        </table>
        
        <div class="mt-3 text-muted small">
            <span>Método: <strong>POST</strong></span> | 
            <span>Destino: <code>/request-body</code></span>
        </div>
        
        <hr>
        <a href="index.jsp" class="btn btn-sm btn-secondary">Voltar ao Painel</a>
    </div>
</div>

</body>
</html>