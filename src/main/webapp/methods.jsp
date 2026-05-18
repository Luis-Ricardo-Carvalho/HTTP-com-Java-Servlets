<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Métodos Suportados pelo Servidor</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { padding-top: 30px; font-family: sans-serif; }
        .info-box { border: 1px solid #ccc; padding: 20px; max-width: 600px; }
        h3 { font-size: 1.2rem; margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 5px; }
    </style>
</head>
<body>

<div class="container">
    <div class="info-box">
        <h3>Método HTTP: OPTIONS (Capacidades do Servidor)</h3>
        
        <table class="table table-sm table-bordered mt-3">
            <tbody>
                <tr>
                    <td class="fw-bold bg-light" style="width: 35%;">Cabeçalho 'Allow':</td>
                    <td class="font-monospace text-success fw-bold">${metodosPermitidos}</td>
                </tr>
            </tbody>
        </table>

        <p class="small text-muted mt-3">
            O método <code>OPTIONS</code> é utilizado para requisitar informações sobre as opções de comunicação disponíveis no servidor para o recurso alvo. O retorno principal ocorre através do cabeçalho de resposta <code>Allow</code>.
        </p>
        
        <hr>
        <a href="index.jsp" class="btn btn-sm btn-secondary">Voltar ao Painel</a>
    </div>
</div>

</body>
</html>