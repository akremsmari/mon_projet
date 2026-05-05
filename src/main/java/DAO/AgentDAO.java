package DAO;

import model.Agent;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AgentDAO {

    private Connection conn;

    public AgentDAO() throws SQLException {
        this.conn = DatabaseConnection.getConnection();
    }

    public Agent connecter(String email, String motDePasse) throws SQLException {
        String sql = "SELECT * FROM agent WHERE email=? AND mot_de_passe=? AND actif=true";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, motDePasse);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        }
        return null;
    }

    public boolean ajouter(Agent a) throws SQLException {
        String sql = "INSERT INTO agent (nom,prenom,email,telephone,mot_de_passe,actif) VALUES (?,?,?,?,?,true)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, a.getNom());
            ps.setString(2, a.getPrenom());
            ps.setString(3, a.getEmail());
            ps.setString(4, a.getTelephone());
            ps.setString(5, a.getMotDePasse());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean modifier(Agent a) throws SQLException {
        String sql = "UPDATE agent SET nom=?,prenom=?,email=?,telephone=? WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, a.getNom());
            ps.setString(2, a.getPrenom());
            ps.setString(3, a.getEmail());
            ps.setString(4, a.getTelephone());
            ps.setInt(5, a.getId());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean modifierMotDePasse(int id, String mdp) throws SQLException {
        String sql = "UPDATE agent SET mot_de_passe=? WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, mdp);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean supprimer(int id) throws SQLException {
        String sql = "DELETE FROM agent WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    public Agent trouverParId(int id) throws SQLException {
        String sql = "SELECT * FROM agent WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        }
        return null;
    }

    public List<Agent> listerTous() throws SQLException {
        List<Agent> liste = new ArrayList<>();
        String sql = "SELECT * FROM agent ORDER BY nom";
        try (Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) liste.add(mapRow(rs));
        }
        return liste;
    }

    private Agent mapRow(ResultSet rs) throws SQLException {
        Agent a = new Agent();
        a.setId(rs.getInt("id"));
        a.setNom(rs.getString("nom"));
        a.setPrenom(rs.getString("prenom"));
        a.setEmail(rs.getString("email"));
        a.setTelephone(rs.getString("telephone"));
        a.setMotDePasse(rs.getString("mot_de_passe"));
        a.setActif(rs.getBoolean("actif"));
        Timestamp ts = rs.getTimestamp("date_creation");
        if (ts != null) a.setDateCreation(ts.toLocalDateTime());
        return a;
    }
}