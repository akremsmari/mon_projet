package controller;

import DAO.BienDAO;
import DAO.ReservationDAO;
import model.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet({"/reservation", "/annuler_reservation", "/confirmerReservation",
             "/mes_reservations", "/reservations_filtrees", "/reservations_en_attente"})
public class ReservationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String uri = req.getRequestURI();
        HttpSession session = req.getSession(false);

        try {
            ReservationDAO dao = new ReservationDAO();

            if (uri.contains("mes_reservations")) {
                // Vérifier session client
                if (session == null || session.getAttribute("client") == null) {
                    resp.sendRedirect(req.getContextPath() + "/login");
                    return;
                }
                Client client = (Client) session.getAttribute("client");
                req.setAttribute("reservations", dao.parClient(client.getId()));
                req.getRequestDispatcher("/mes_reservations.jsp").forward(req, resp);

            } else if (uri.contains("annuler_reservation")) {
                if (session == null || session.getAttribute("client") == null) {
                    resp.sendRedirect(req.getContextPath() + "/login");
                    return;
                }
                dao.annuler(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/mes_reservations");

            } else if (uri.contains("confirmerReservation")) {
                // Accessible agent ou admin
                if (session == null ||
                   (session.getAttribute("agent") == null && !"ADMIN".equals(session.getAttribute("role")))) {
                    resp.sendRedirect(req.getContextPath() + "/login");
                    return;
                }
                int id = Integer.parseInt(req.getParameter("id"));
                String action = req.getParameter("action");
                String statut = "confirmer".equals(action) ? "CONFIRMEE" : "ANNULEE";
                Agent agent = (Agent) session.getAttribute("agent");
                dao.changerStatut(id, statut, agent != null ? agent.getId() : null);
                resp.sendRedirect(req.getContextPath() + "/reservations_en_attente");

            } else if (uri.contains("reservations_en_attente")) {
                if (session == null ||
                   (session.getAttribute("agent") == null && !"ADMIN".equals(session.getAttribute("role")))) {
                    resp.sendRedirect(req.getContextPath() + "/login");
                    return;
                }
                req.setAttribute("reservations", dao.enAttente());
                req.getRequestDispatcher("/reservations_en_attente.jsp").forward(req, resp);

            } else if (uri.contains("reservations_filtrees")) {
                if (session == null ||
                   (session.getAttribute("agent") == null && !"ADMIN".equals(session.getAttribute("role")))) {
                    resp.sendRedirect(req.getContextPath() + "/login");
                    return;
                }
                String statut    = req.getParameter("statut");
                String debStr    = req.getParameter("dateDebut");
                String finStr    = req.getParameter("dateFin");
                String nomClient = req.getParameter("nomClient");
                String marque    = req.getParameter("marque");
                LocalDate debut  = (debStr != null && !debStr.isEmpty()) ? LocalDate.parse(debStr) : null;
                LocalDate fin    = (finStr != null && !finStr.isEmpty()) ? LocalDate.parse(finStr) : null;
                req.setAttribute("reservations", dao.filtrer(statut, debut, fin, nomClient, marque));
                req.getRequestDispatcher("/reservations_filtrees.jsp").forward(req, resp);

            } else if (uri.contains("reservation")) {
                // Le visiteur peut voir le formulaire, mais s'il n'est pas connecté on redirige
                if (session == null || session.getAttribute("client") == null) {
                    resp.sendRedirect(req.getContextPath() + "/login");
                    return;
                }
                BienDAO bienDAO = new BienDAO();
                req.setAttribute("bien", bienDAO.trouverParId(Integer.parseInt(req.getParameter("id"))));
                req.getRequestDispatcher("/reservation.jsp").forward(req, resp);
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

        // ── Vérification session AVANT tout traitement ──
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("client") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Client client = (Client) session.getAttribute("client");

        try {
            int bienId = Integer.parseInt(req.getParameter("bienId"));
            LocalDate debut = LocalDate.parse(req.getParameter("dateDebut"));
            LocalDate fin   = LocalDate.parse(req.getParameter("dateFin"));

            // Validation des dates
            if (!fin.isAfter(debut)) {
                BienDAO bienDAO = new BienDAO();
                req.setAttribute("bien", bienDAO.trouverParId(bienId));
                req.setAttribute("error", "La date de fin doit être après la date de début.");
                req.getRequestDispatcher("/reservation.jsp").forward(req, resp);
                return;
            }

            BienDAO bienDAO = new BienDAO();
            Bien bien = bienDAO.trouverParId(bienId);

            if (bien == null) {
                req.setAttribute("errorMessage", "Véhicule introuvable.");
                req.getRequestDispatcher("/errorPage.jsp").forward(req, resp);
                return;
            }

            ReservationDAO dao = new ReservationDAO();

            if (!dao.estDisponible(bienId, debut, fin)) {
                req.setAttribute("bien", bien);
                req.setAttribute("error", "Ce véhicule n'est pas disponible pour ces dates.");
                req.getRequestDispatcher("/reservation.jsp").forward(req, resp);
                return;
            }

            long nbJours = java.time.temporal.ChronoUnit.DAYS.between(debut, fin);

            Reservation r = new Reservation();
            r.setClient(client);
            r.setBien(bien);
            r.setDateDebut(debut);
            r.setDateFin(fin);
            r.setMontantTotal(nbJours * bien.getPrixParJour());
            dao.creer(r);

            req.setAttribute("reservation", r);
            req.getRequestDispatcher("/confirmerReservation.jsp").forward(req, resp);

        } catch (NumberFormatException e) {
            req.setAttribute("errorMessage", "Paramètres invalides : " + e.getMessage());
            req.getRequestDispatcher("/errorPage.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("errorMessage", e.getMessage());
            req.getRequestDispatcher("/errorPage.jsp").forward(req, resp);
        }
    }
}