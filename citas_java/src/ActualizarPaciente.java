import java.sql.*;

public class ActualizarPaciente {
    public static void main(String[] args) {
        try (Connection conn = ConexionDB.conectar()) {
            PreparedStatement ps = conn.prepareStatement(
                "UPDATE pacientes SET nombre = ? WHERE id_paciente = ?");
            ps.setString(1, "Diego Actualizado");
            ps.setInt(2, 1); // Cambia el ID según tu base
            ps.executeUpdate();
            System.out.println("✅ Paciente actualizado.");
        } catch (Exception e) {
            System.out.println("❌ Error: " + e.getMessage());
        }
    }
}
