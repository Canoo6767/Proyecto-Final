import java.sql.*;

public class LeerCitas {
    public static void main(String[] args) {
        try (Connection conn = ConexionDB.conectar()) {
            Statement st = conn.createStatement();
            ResultSet rs = st.executeQuery(
                "SELECT c.id_cita, c.fecha, c.hora, p.nombre AS paciente, d.nombre AS doctor " +
                "FROM citas c JOIN pacientes p ON c.id_paciente = p.id_paciente " +
                "JOIN doctores d ON c.id_doctor = d.id_doctor ORDER BY c.fecha DESC");

            while (rs.next()) {
                System.out.println(rs.getInt("id_cita") + " | " +
                                   rs.getString("fecha") + " | " +
                                   rs.getString("hora") + " | " +
                                   rs.getString("paciente") + " | " +
                                   rs.getString("doctor"));
            }
        } catch (Exception e) {
            System.out.println("❌ Error: " + e.getMessage());
        }
    }
}
