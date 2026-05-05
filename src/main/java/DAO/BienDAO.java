package DAO;

import model.Bien;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BienDAO {

    private Connection conn;

    public BienDAO() throws SQLException {
        this.conn = DatabaseConnection.getConnection();
    }

    public boolean ajouter(Bien b) throws SQLException {
        String sql = "INSERT INTO bien (marque,modele,annee,carburant,transmission,nb_places,prix_par_jour,disponible,image_url,description) VALUES (?,?,?,?,?,?,?,?,?,?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, b.getMarque());
            ps.setString(2, b.getModele());
            ps.setInt(3, b.getAnnee());
            ps.setString(4, b.getCarburant());
            ps.setString(5, b.getTransmission());
            ps.setInt(6, b.getNbPlaces());
            ps.setDouble(7, b.getPrixParJour());
            ps.setBoolean(8, b.isDisponible());
            ps.setString(9, b.getImageUrl());
            ps.setString(10, b.getDescription());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean modifier(Bien b) throws SQLException {
        String sql = "UPDATE bien SET marque=?,modele=?,annee=?,carburant=?,transmission=?,nb_places=?,prix_par_jour=?,disponible=?,image_url=?,description=? WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, b.getMarque());
            ps.setString(2, b.getModele());
            ps.setInt(3, b.getAnnee());
            ps.setString(4, b.getCarburant());
            ps.setString(5, b.getTransmission());
            ps.setInt(6, b.getNbPlaces());
            ps.setDouble(7, b.getPrixParJour());
            ps.setBoolean(8, b.isDisponible());
            ps.setString(9, b.getImageUrl());
            ps.setString(10, b.getDescription());
            ps.setInt(11, b.getId());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean supprimer(int id) throws SQLException {
        String sql = "DELETE FROM bien WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    public Bien trouverParId(int id) throws SQLException {
        String sql = "SELECT * FROM bien WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        }
        return null;
    }

    public List<Bien> listerTous() throws SQLException {
        List<Bien> liste = new ArrayList<>();
        String sql = "SELECT * FROM bien ORDER BY marque";
        try (Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) liste.add(mapRow(rs));
        }
        return liste;
    }

    public List<Bien> filtrer(String marque, String carburant,
                               String transmission, Double prixMax,
                               Boolean disponible) throws SQLException {
        List<Bien> liste = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM bien WHERE 1=1 ");
        if (marque != null && !marque.isEmpty()) sql.append("AND marque LIKE ? ");
        if (carburant != null && !carburant.isEmpty()) sql.append("AND carburant=? ");
        if (transmission != null && !transmission.isEmpty()) sql.append("AND transmission=? ");
        if (prixMax != null) sql.append("AND prix_par_jour<=? ");
        if (disponible != null) sql.append("AND disponible=? ");
        sql.append("ORDER BY marque");

        try (PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int i = 1;
            if (marque != null && !marque.isEmpty()) ps.setString(i++, "%" + marque + "%");
            if (carburant != null && !carburant.isEmpty()) ps.setString(i++, carburant);
            if (transmission != null && !transmission.isEmpty()) ps.setString(i++, transmission);
            if (prixMax != null) ps.setDouble(i++, prixMax);
            if (disponible != null) ps.setBoolean(i++, disponible);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) liste.add(mapRow(rs));
            }
        }
        return liste;
    }

    private Bien mapRow(ResultSet rs) throws SQLException {
        Bien b = new Bien();
        b.setId(rs.getInt("id"));
        b.setMarque(rs.getString("marque"));
        b.setModele(rs.getString("modele"));
        b.setAnnee(rs.getInt("annee"));
        b.setCarburant(rs.getString("carburant"));
        b.setTransmission(rs.getString("transmission"));
        b.setNbPlaces(rs.getInt("nb_places"));
        b.setPrixParJour(rs.getDouble("prix_par_jour"));
        b.setDisponible(rs.getBoolean("disponible"));
        b.setImageUrl(rs.getString("image_url"));
        b.setDescription(rs.getString("description"));
        return b;
    }
}