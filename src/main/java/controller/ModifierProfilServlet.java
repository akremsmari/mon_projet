package controller;

import DAO.ClientDAO;
import model.Client;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/modifier_profil")
public class ModifierProfilServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/modifier_profil.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Client client = (Client) session.getAttribute("client");
        try {
            ClientDAO dao = new ClientDAO();
            client.setNom(req.getParameter("nom").trim());
            client.setPrenom(req.getParameter("prenom").trim());
            client.setTelephone(req.getParameter("telephone"));
            dao.modifierProfil(client);
            String mdp = req.getParameter("motDePasse");
            if (mdp != null && !mdp.isEmpty())
                dao.modifierMotDePasse(client.getId(), mdp);
            session.setAttribute("client", client);
            resp.sendRedirect(req.getContextPath() + "/mon_profil.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/modifier_profil.jsp").forward(req, resp);
        }
    }
}