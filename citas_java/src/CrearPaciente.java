import java.sql.*;

public class CrearPaciente {
    public static void main(String[] args) {
        try (Connection conn = ConexionDB.conectar()) {
            PreparedStatement ps = conn.prepareStatement("CALL agregar_paciente(?, ?, ?)");
            ps.setString(1, "Diego Cano");
            ps.setString(2, "8181234567");
            ps.setString(3, "diego@mail.com");
            ps.execute();
            System.out.println("✅ Paciente creado.");
        } catch (Exception e) {
            System.out.println("❌ Error: " + e.getMessage());
        }
    }
}
