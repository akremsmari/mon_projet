package DAO;

import model.Client;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ClientDAO {

    private Connection conn;

    public ClientDAO() throws SQLException {
        this.conn = DatabaseConnection.getConnection();
    }

    public Client connecter(String email, String motDePasse) throws SQLException {
        String sql = "SELECT * FROM client WHERE email=? AND mot_de_passe=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, motDePasse);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        }
        return null;
    }

    public Client getClientByEmail(String email) throws SQLException {
        String sql = "SELECT * FROM client WHERE email=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        }
        return null;
    }

    public boolean inscrire(Client c) throws SQLException {
        String sql = "INSERT INTO client (nom,prenom,email,telephone,mot_de_passe,role) VALUES (?,?,?,?,?,?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, c.getNom());
            ps.setString(2, c.getPrenom());
            ps.setString(3, c.getEmail());
            ps.setString(4, c.getTelephone());
            ps.setString(5, c.getMotDePasse());
            ps.setString(6, c.getRole() != null ? c.getRole() : "CLIENT");
            return ps.executeUpdate() > 0;
        }
    }

    public Client trouverParId(int id) throws SQLException {
        String sql = "SELECT * FROM client WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        }
        return null;
    }

    public boolean modifierProfil(Client c) throws SQLException {
        String sql = "UPDATE client SET nom=?,prenom=?,telephone=? WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, c.getNom());
            ps.setString(2, c.getPrenom());
            ps.setString(3, c.getTelephone());
            ps.setInt(4, c.getId());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean modifierMotDePasse(int id, String mdp) throws SQLException {
        String sql = "UPDATE client SET mot_de_passe=? WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, mdp);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean emailExiste(String email) throws SQLException {
        String sql = "SELECT COUNT(*) FROM client WHERE email=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1) > 0;
            }
        }
        return false;
    }

    public List<Client> listerTous() throws SQLException {
        List<Client> liste = new ArrayList<>();
        String sql = "SELECT * FROM client ORDER BY nom";
        try (Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) liste.add(mapRow(rs));
        }
        return liste;
    }

    private Client mapRow(ResultSet rs) throws SQLException {
        Client c = new Client();
        c.setId(rs.getInt("id"));
        c.setNom(rs.getString("nom"));
        c.setPrenom(rs.getString("prenom"));
        c.setEmail(rs.getString("email"));
        c.setTelephone(rs.getString("telephone"));
        c.setMotDePasse(rs.getString("mot_de_passe"));
        c.setRole(rs.getString("role"));
        Timestamp ts = rs.getTimestamp("date_creation");
        if (ts != null) c.setDateCreation(ts.toLocalDateTime());
        return c;
    }
}