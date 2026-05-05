package controller;

import DAO.ClientDAO;
import model.Client;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

@WebServlet("/inscription")
public class InscriptionServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/inscription.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Forcer l'encodage UTF-8 de la requête
        req.setCharacterEncoding("UTF-8");

        String nom        = req.getParameter("nom").trim();
        String prenom     = req.getParameter("prenom").trim();
        String email      = req.getParameter("email").trim();
        String telephone  = req.getParameter("telephone");
        String motDePasse = req.getParameter("motDePasse");
        String confirmMdp = req.getParameter("confirmMotDePasse");

        if (!motDePasse.equals(confirmMdp)) {
            req.setAttribute("error", "Les mots de passe ne correspondent pas.");
            req.getRequestDispatcher("/inscription.jsp").forward(req, resp);
            return;
        }

        try {
            ClientDAO dao = new ClientDAO();
            if (dao.emailExiste(email)) {
                req.setAttribute("error", "Cet email est déjà utilisé.");
                req.getRequestDispatcher("/inscription.jsp").forward(req, resp);
                return;
            }
            Client c = new Client();
            c.setNom(nom);
            c.setPrenom(prenom);
            c.setEmail(email);
            c.setTelephone(telephone);
            c.setMotDePasse(motDePasse);
            c.setRole("CLIENT");

            if (dao.inscrire(c)) {
                // Encoder le message en UTF-8 pour éviter les erreurs de décodage
                String msg = URLEncoder.encode("Inscription réussie !", StandardCharsets.UTF_8);
                resp.sendRedirect(req.getContextPath() + "/login?success=" + msg);
            } else {
                req.setAttribute("error", "Erreur lors de l'inscription.");
                req.getRequestDispatcher("/inscription.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur : " + e.getMessage());
            req.getRequestDispatcher("/inscription.jsp").forward(req, resp);
        }
    }
}