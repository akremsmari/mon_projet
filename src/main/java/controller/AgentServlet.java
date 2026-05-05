package controller;

import DAO.AgentDAO;
import model.Agent;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet({"/ajouterAgent","/modifierAgent","/supprimerAgent","/agentList"})
public class AgentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String uri = req.getRequestURI();
        try {
            AgentDAO dao = new AgentDAO();
            if (uri.contains("agentList")) {
                req.setAttribute("agents", dao.listerTous());
                req.getRequestDispatcher("/agentList.jsp").forward(req, resp);
            } else if (uri.contains("modifierAgent")) {
                req.setAttribute("agent", dao.trouverParId(Integer.parseInt(req.getParameter("id"))));
                req.getRequestDispatcher("/modifierAgent.jsp").forward(req, resp);
            } else if (uri.contains("supprimerAgent")) {
                dao.supprimer(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/agentList");
            } else {
                req.getRequestDispatcher("/ajouterAgent.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("errorMessage", e.getMessage());
            req.getRequestDispatcher("/errorPage.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String uri = req.getRequestURI();
        try {
            AgentDAO dao = new AgentDAO();
            Agent a = new Agent();
            a.setNom(req.getParameter("nom"));
            a.setPrenom(req.getParameter("prenom"));
            a.setEmail(req.getParameter("email"));
            a.setTelephone(req.getParameter("telephone"));
            a.setMotDePasse(req.getParameter("motDePasse"));
            if (uri.contains("ajouterAgent")) {
                dao.ajouter(a);
            } else if (uri.contains("modifierAgent")) {
                a.setId(Integer.parseInt(req.getParameter("id")));
                dao.modifier(a);
                String mdp = req.getParameter("motDePasse");
                if (mdp != null && !mdp.isEmpty())
                    dao.modifierMotDePasse(a.getId(), mdp);
            }
            resp.sendRedirect(req.getContextPath() + "/agentList");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/errorPage.jsp").forward(req, resp);
        }
    }
}