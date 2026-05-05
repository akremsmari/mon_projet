package controller;

import DAO.AgentDAO;
import DAO.ClientDAO;
import model.Agent;
import model.Client;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email      = req.getParameter("email");
        String motDePasse = req.getParameter("motDePasse");

        if (email == null || motDePasse == null ||
            email.trim().isEmpty() || motDePasse.trim().isEmpty()) {
            req.setAttribute("error", "Champs vides.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        email = email.trim();
        motDePasse = motDePasse.trim();

        try {
            ClientDAO clientDAO = new ClientDAO();
            Client client = clientDAO.connecter(email, motDePasse);

            if (client != null) {
                HttpSession session = req.getSession();
                session.setAttribute("client", client);
                session.setAttribute("role", client.getRole());
                if ("ADMIN".equals(client.getRole())) {
                    resp.sendRedirect(req.getContextPath() + "/accueilAdmin.jsp");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/accueil.jsp");
                }
                return;
            }

            AgentDAO agentDAO = new AgentDAO();
            Agent agent = agentDAO.connecter(email, motDePasse);

            if (agent != null) {
                HttpSession session = req.getSession();
                session.setAttribute("agent", agent);
                session.setAttribute("role", "AGENT");
                resp.sendRedirect(req.getContextPath() + "/accueilAgent.jsp");
                return;
            }

            req.setAttribute("error", "Email ou mot de passe incorrect.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur : " + e.getMessage());
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }
    }
}