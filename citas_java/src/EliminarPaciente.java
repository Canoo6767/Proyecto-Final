import java.sql.*;

public class EliminarPaciente {
    public static void main(String[] args) {
        try (Connection conn = ConexionDB.conectar()) {
            PreparedStatement ps = conn.prepareStatement("DELETE FROM pacientes WHERE id_paciente = ?");
            ps.setInt(1, 1); // Cambia el ID según tu base
            ps.executeUpdate();
            System.out.println("✅ Paciente eliminado.");
        } catch (Exception e) {
            System.out.println("❌ Error: " + e.getMessage());
        }
    }
}
