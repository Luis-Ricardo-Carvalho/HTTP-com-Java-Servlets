package classes;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/methods")
public class Metodos extends HttpServlet {
	private static final long serialVersionUID = 1L;

    @Override
    protected void doOptions(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setHeader("Allow", "GET, POST, OPTIONS, PUT, DELETE");
        response.setStatus(HttpServletResponse.SC_OK);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String metodosPermitidos = "GET, POST, OPTIONS, PUT, DELETE";
        
        request.setAttribute("metodosPermitidos", metodosPermitidos);
        
        request.getRequestDispatcher("/methods.jsp").forward(request, response);
    }
}