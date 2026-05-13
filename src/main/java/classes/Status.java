package classes;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/status")
public class Status extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String codeParam = request.getParameter("code");
        
        try {
            int code = (codeParam != null) ? Integer.parseInt(codeParam) : 200;

            if (code == 404) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Ops! O recurso solicitado não existe.");
            } else if (code == 500) {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Erro interno simulado no servidor.");
            } else {
                response.setStatus(HttpServletResponse.SC_OK);
                response.setContentType("text/html");
                response.getWriter().println("<h1>Status 200 OK</h1><p>Requisição processada com sucesso!</p>");
                response.getWriter().println("<a href='index.jsp'>Voltar</a>");
            }
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Código de status inválido.");
        }
    }
}