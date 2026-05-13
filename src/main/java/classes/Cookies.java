package classes;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/session")
public class Cookies extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String userName = null;
        Cookie[] cookies = request.getCookies();

        if (cookies != null) {
            for (Cookie c : cookies) {
                if ("user_token".equals(c.getName())) {
                    userName = c.getValue();
                    break;
                }
            }
        }

        if (userName == null) {
            userName = "User_" + System.currentTimeMillis() % 10000;
            Cookie userCookie = new Cookie("user_token", userName);
            userCookie.setMaxAge(3600);
            response.addCookie(userCookie);
            request.setAttribute("mensagem", "Olá! Esta é sua primeira visita. Criamos o cookie: " + userName);
        } else {
            request.setAttribute("mensagem", "Bem-vindo de volta! Seu ID armazenado no cookie é: " + userName);
        }

        request.getRequestDispatcher("/session.jsp").forward(request, response);
    }
}