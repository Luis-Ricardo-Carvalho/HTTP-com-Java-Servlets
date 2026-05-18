<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Controle de Sessão e Cookies</title>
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
        <h3>Controle de Estado (HTTP GET /session)</h3>
        
        <table class="table table-sm table-bordered mt-3">
            <tbody>
                <tr>
                    <td class="fw-bold bg-light text-center p-3 fs-5 text-secondary">
                        ${mensagem}
                    </td>
                </tr>
            </tbody>
        </table>

        <p class="small text-muted mt-3">
            O protocolo HTTP é nativamente <em>stateless</em> (não guarda estado). O servidor utilizou a classe <code>jakarta.servlet.http.Cookie</code> (ou <code>javax</code>) para injetar um identificador no seu navegador, permitindo o reconhecimento em requisições futuras.
        </p>
        
        <hr>
        <div class="d-flex gap-2">
            <a href="session" class="btn btn-sm btn-dark">Simular Nova Visita</a>
            <a href="index.jsp" class="btn btn-sm btn-secondary">Voltar ao Painel</a>
        </div>
    </div>
</div>

</body>
</html>