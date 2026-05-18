<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Laboratório HTTP - Servlets</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { padding-top: 30px; font-family: sans-serif; }
        .section-box { border: 1px solid #ccc; padding: 15px; margin-bottom: 20px; }
        h3 { font-size: 1.3rem; margin-bottom: 10px; border-bottom: 1px solid #eee; padding-bottom: 5px; }
    </style>
</head>
<body>

<div class="container">
    <div class="mb-4">
        <h2>Painel de Testes HTTP</h2>
        <p class="text-muted">Exercício prático de Java Servlets (SOLID e MVC)</p>
        <hr>
    </div>

    <div class="row">
        <div class="col-md-6">
            
            <div class="section-box">
                <h3>Cabeçalhos (GET /headers)</h3>
                <p class="small text-muted">Analise os metadados enviados pelo navegador.</p>
                <a href="headers" class="btn btn-sm btn-secondary">Executar Teste</a>
            </div>

            <div class="section-box">
                <h3>Cookies e Sessão (GET /session)</h3>
                <p class="small text-muted">Simule a identificação de um usuário usando persistência local.</p>
                <a href="session" class="btn btn-sm btn-secondary">Executar Teste</a>
            </div>

            <div class="section-box">
                <h3>Métodos Suportados (OPTIONS /methods)</h3>
                <p class="small text-muted">Verifique quais métodos o servidor aceita para este recurso.</p>
                <a href="methods" class="btn btn-sm btn-secondary">Executar Teste</a>
            </div>

            <div class="section-box">
                <h3>Status HTTP (GET /status)</h3>
                <p class="small text-muted">Force o servidor a retornar respostas com códigos específicos:</p>
                <div class="btn-group">
                    <a href="status?code=200" class="btn btn-sm btn-outline-dark">Código 200 (OK)</a>
                    <a href="status?code=404" class="btn btn-sm btn-outline-dark">Código 404 (Not Found)</a>
                    <a href="status?code=500" class="btn btn-sm btn-outline-dark">Código 500 (Internal Error)</a>
                </div>
            </div>

        </div>

        <div class="col-md-6">
            <div class="section-box h-100">
                <h3>Manipulação de Corpo (POST /request-body)</h3>
                <p class="small text-muted">Envie dados encapsulados diretamente no corpo da requisição.</p>
                
                <form action="request-body" method="POST" class="mt-3">
                    <div class="mb-3">
                        <label class="form-label small fw-bold">Nome:</label>
                        <input type="text" name="nome" class="form-control form-control-sm" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label small fw-bold">Email:</label>
                        <input type="email" name="email" class="form-control" class="form-control form-control-sm" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label small fw-bold">Mensagem:</label>
                        <textarea name="mensagem" class="form-control form-control-sm" rows="3"></textarea>
                    </div>
                    
                    <button type="submit" class="btn btn-sm btn-dark">Enviar via POST</button>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>