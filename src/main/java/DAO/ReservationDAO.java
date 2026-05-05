package DAO;

import model.*;
import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAO {

    private Connection conn;

    public ReservationDAO() throws SQLException {
        this.conn = DatabaseConnection.getConnection();
    }

    public boolean creer(Reservation r) throws SQLException {
        // 5 colonnes → 5 points d'interrogation
        String sql = "INSERT INTO reservation (client_id, bien_id, date_debut, date_fin, montant_total, statut) "
                   + "VALUES (?, ?, ?, ?, ?, 'EN_ATTENTE')";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, r.getClient().getId());   // client_id
            ps.setInt(2, r.getBien().getId());      // bien_id
            ps.setDate(3, Date.valueOf(r.getDateDebut()));  // date_debut
            ps.setDate(4, Date.valueOf(r.getDateFin()));    // date_fin
            ps.setDouble(5, r.getMontantTotal());   // montant_total
            return ps.executeUpdate() > 0;
        }
    }

    public boolean annuler(int id) throws SQLException {
        String sql = "UPDATE reservation SET statut='ANNULEE' WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean changerStatut(int id, String statut, Integer agentId) throws SQLException {
        String sql = "UPDATE reservation SET statut=?, agent_id=? WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, statut);
            if (agentId != null) ps.setInt(2, agentId);
            else ps.setNull(2, Types.INTEGER);
            ps.setInt(3, id);
            return ps.executeUpdate() > 0;
        }
    }

    public List<Reservation> parClient(int clientId) throws SQLException {
        List<Reservation> liste = new ArrayList<>();
        String sql = "SELECT r.*, b.marque, b.modele, b.prix_par_jour, b.image_url "
                   + "FROM reservation r "
                   + "JOIN bien b ON r.bien_id = b.id "
                   + "WHERE r.client_id = ? "
                   + "ORDER BY r.date_reservation DESC";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, clientId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) liste.add(mapRow(rs));
            }
        }
        return liste;
    }

    public List<Reservation> enAttente() throws SQLException {
        List<Reservation> liste = new ArrayList<>();
        String sql = "SELECT r.*, b.marque, b.modele, b.prix_par_jour, b.image_url, "
                   + "c.nom AS client_nom, c.prenom AS client_prenom, c.email AS client_email "
                   + "FROM reservation r "
                   + "JOIN bien b ON r.bien_id = b.id "
                   + "JOIN client c ON r.client_id = c.id "
                   + "WHERE r.statut = 'EN_ATTENTE' "
                   + "ORDER BY r.date_reservation";
        try (Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) liste.add(mapRowAvecClient(rs));
        }
        return liste;
    }

    public List<Reservation> filtrer(String statut, LocalDate dateDebut,
                                      LocalDate dateFin, String nomClient,
                                      String marque) throws SQLException {
        List<Reservation> liste = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT r.*, b.marque, b.modele, b.prix_par_jour, b.image_url, "
          + "c.nom AS client_nom, c.prenom AS client_prenom, c.email AS client_email "
          + "FROM reservation r "
          + "JOIN bien b ON r.bien_id = b.id "
          + "JOIN client c ON r.client_id = c.id "
          + "WHERE 1=1 ");

        if (statut    != null && !statut.isEmpty())    sql.append("AND r.statut = ? ");
        if (dateDebut != null)                          sql.append("AND r.date_debut >= ? ");
        if (dateFin   != null)                          sql.append("AND r.date_fin <= ? ");
        if (nomClient != null && !nomClient.isEmpty())  sql.append("AND (c.nom LIKE ? OR c.prenom LIKE ?) ");
        if (marque    != null && !marque.isEmpty())     sql.append("AND b.marque LIKE ? ");
        sql.append("ORDER BY r.date_reservation DESC");

        try (PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int i = 1;
            if (statut    != null && !statut.isEmpty())    ps.setString(i++, statut);
            if (dateDebut != null)                          ps.setDate(i++, Date.valueOf(dateDebut));
            if (dateFin   != null)                          ps.setDate(i++, Date.valueOf(dateFin));
            if (nomClient != null && !nomClient.isEmpty()) {
                ps.setString(i++, "%" + nomClient + "%");
                ps.setString(i++, "%" + nomClient + "%");
            }
            if (marque != null && !marque.isEmpty())       ps.setString(i++, "%" + marque + "%");

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) liste.add(mapRowAvecClient(rs));
            }
        }
        return liste;
    }

    public boolean estDisponible(int bienId, LocalDate debut, LocalDate fin) throws SQLException {
        String sql = "SELECT COUNT(*) FROM reservation "
                   + "WHERE bien_id = ? "
                   + "AND statut NOT IN ('ANNULEE','TERMINEE') "
                   + "AND date_debut < ? "
                   + "AND date_fin > ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, bienId);
            ps.setDate(2, Date.valueOf(fin));
            ps.setDate(3, Date.valueOf(debut));
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1) == 0;
            }
        }
        return false;
    }

    // ── Mappers ──────────────────────────────────────────────

    private Reservation mapRow(ResultSet rs) throws SQLException {
        Reservation r = new Reservation();
        r.setId(rs.getInt("id"));
        r.setDateDebut(rs.getDate("date_debut").toLocalDate());
        r.setDateFin(rs.getDate("date_fin").toLocalDate());
        r.setMontantTotal(rs.getDouble("montant_total"));
        r.setStatut(rs.getString("statut"));
        Timestamp ts = rs.getTimestamp("date_reservation");
        if (ts != null) r.setDateReservation(ts.toLocalDateTime());

        Bien b = new Bien();
        b.setId(rs.getInt("bien_id"));
        b.setMarque(rs.getString("marque"));
        b.setModele(rs.getString("modele"));
        b.setPrixParJour(rs.getDouble("prix_par_jour"));
        b.setImageUrl(rs.getString("image_url"));
        r.setBien(b);

        Client c = new Client();
        c.setId(rs.getInt("client_id"));
        r.setClient(c);
        return r;
    }

    private Reservation mapRowAvecClient(ResultSet rs) throws SQLException {
        Reservation r = mapRow(rs);
        r.getClient().setNom(rs.getString("client_nom"));
        r.getClient().setPrenom(rs.getString("client_prenom"));
        r.getClient().setEmail(rs.getString("client_email"));
        return r;
    }
}