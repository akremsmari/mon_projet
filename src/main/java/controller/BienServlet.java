package controller;

import DAO.BienDAO;
import model.Bien;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet({"/listBiens","/ajouterBien","/modifierBien","/supprimerBien","/detail_bien"})
public class BienServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String uri = req.getRequestURI();
        try {
            BienDAO dao = new BienDAO();
            if (uri.contains("listBiens")) {
                String marque       = req.getParameter("marque");
                String carburant    = req.getParameter("carburant");
                String transmission = req.getParameter("transmission");
                String prixMaxStr   = req.getParameter("prixMax");
                String dispoStr     = req.getParameter("disponible");
                Double prixMax   = (prixMaxStr != null && !prixMaxStr.isEmpty()) ? Double.parseDouble(prixMaxStr) : null;
                Boolean disponible = (dispoStr != null && !dispoStr.isEmpty()) ? Boolean.parseBoolean(dispoStr) : null;
                List<Bien> liste = dao.filtrer(marque, carburant, transmission, prixMax, disponible);
                req.setAttribute("listeBiens", liste);
                req.getRequestDispatcher("/listBiens.jsp").forward(req, resp);
            } else if (uri.contains("detail_bien")) {
                int id = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("bien", dao.trouverParId(id));
                req.getRequestDispatcher("/detail_bien.jsp").forward(req, resp);
            } else if (uri.contains("modifierBien")) {
                int id = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("bien", dao.trouverParId(id));
                req.getRequestDispatcher("/modifierBien.jsp").forward(req, resp);
            } else if (uri.contains("supprimerBien")) {
                dao.supprimer(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/listBiens");
            } else {
                req.getRequestDispatcher("/ajouterBien.jsp").forward(req, resp);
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
            BienDAO dao = new BienDAO();
            Bien b = new Bien();
            b.setMarque(req.getParameter("marque"));
            b.setModele(req.getParameter("modele"));
            b.setAnnee(Integer.parseInt(req.getParameter("annee")));
            b.setCarburant(req.getParameter("carburant"));
            b.setTransmission(req.getParameter("transmission"));
            b.setNbPlaces(Integer.parseInt(req.getParameter("nbPlaces")));
            b.setPrixParJour(Double.parseDouble(req.getParameter("prixParJour")));
            b.setDisponible(Boolean.parseBoolean(req.getParameter("disponible")));
            b.setImageUrl(req.getParameter("imageUrl"));
            b.setDescription(req.getParameter("description"));

            if (uri.contains("ajouterBien")) {
                dao.ajouter(b);
            } else if (uri.contains("modifierBien")) {
                b.setId(Integer.parseInt(req.getParameter("id")));
                dao.modifier(b);
            }
            resp.sendRedirect(req.getContextPath() + "/listBiens");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("errorMessage", e.getMessage());
            req.getRequestDispatcher("/errorPage.jsp").forward(req, resp);
        }
    }
}