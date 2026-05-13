<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Laboratório HTTP - Servlets</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f7f6; padding-top: 30px; }
        .card { border: none; border-radius: 10px; transition: 0.3s; }
        .card:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.1); }
    </style>
</head>
<body>

<div class="container">
    <div class="text-center mb-5">
        <h1 class="display-4">Painel de Testes HTTP</h1>
        <p class="lead text-muted">Exercício prático de Java Servlets, SOLID e MVC</p>
    </div>

    <div class="row g-4">
        <div class="col-md-4">
            <div class="card h-100 p-3 text-center">
                <h3>Cabeçalhos</h3>
                <p>Analise os metadados enviados pelo seu navegador (User-Agent, IP, etc).</p>
                <a href="headers" class="btn btn-primary mt-auto">Testar GET /headers</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card h-100 p-3 text-center">
                <h3>Cookies e Sessão</h3>
                <p>Simule a identificação de um usuário usando persistência de cookies.</p>
                <a href="session" class="btn btn-info mt-auto text-white">Testar GET /session</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card h-100 p-3 text-center">
                <h3>Status HTTP</h3>
                <p>Force o servidor a retornar erros específicos para testes.</p>
                <div class="d-grid gap-2">
                    <a href="status?code=200" class="btn btn-sm btn-outline-success">Status 200</a>
                    <a href="status?code=404" class="btn btn-sm btn-outline-warning">Status 404</a>
                    <a href="status?code=500" class="btn btn-sm btn-outline-danger">Status 500</a>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card p-4">
                <h3>Manipulação de Corpo (POST)</h3>
                <form action="request-body" method="POST">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Nome</label>
                            <input type="text" name="nome" class="form-control" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" name="email" class="form-control" required>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Mensagem</label>
                        <textarea name="mensagem" class="form-control" rows="2"></textarea>
                    </div>
                    <button type="submit" class="btn btn-success">Enviar via POST /request-body</button>
                </form>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card p-4 text-center h-100">
                <h3>Métodos (OPTIONS)</h3>
                <p>Descubra quais métodos o servidor suporta via chamada assíncrona.</p>
                <button onclick="checkMethods()" class="btn btn-dark mb-3">Verificar Suporte</button>
                <div id="methodResult" class="fw-bold text-success"></div>
            </div>
        </div>
    </div>
</div>

<script>
    async function checkMethods() {
        const resDiv = document.getElementById('methodResult');
        try {
            const response = await fetch('methods', { method: 'OPTIONS' });
            const allow = response.headers.get('Allow');
            resDiv.innerText = "Permitidos: " + (allow ? allow : "Não definido");
        } catch (e) {
            resDiv.innerText = "Erro na requisição.";
        }
    }
</script>

</body>
</html>