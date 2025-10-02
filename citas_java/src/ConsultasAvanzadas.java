import java.sql.*;

public class ConsultasAvanzadas {
    public static void main(String[] args) {
        try (Connection conn = ConexionDB.conectar()) {
            Statement st = conn.createStatement();

            // JOIN
            ResultSet join = st.executeQuery("SELECT p.nombre, c.fecha FROM pacientes p JOIN citas c ON p.id_paciente = c.id_paciente");
            System.out.println("🔗 JOIN:");
            while (join.next()) {
                System.out.println(join.getString("nombre") + " - " + join.getString("fecha"));
            }

            // UNION
            ResultSet union = st.executeQuery("SELECT nombre FROM pacientes UNION SELECT nombre FROM doctores");
            System.out.println("🔗 UNION:");
            while (union.next()) {
                System.out.println(union.getString("nombre"));
            }

            // GROUP BY
            ResultSet group = st.executeQuery("SELECT id_doctor, COUNT(*) AS total FROM citas GROUP BY id_doctor");
            System.out.println("📊 GROUP BY:");
            while (group.next()) {
                System.out.println("Doctor ID: " + group.getInt("id_doctor") + " - Citas: " + group.getInt("total"));
            }

            // ORDER BY
            ResultSet order = st.executeQuery("SELECT * FROM citas ORDER BY fecha DESC");
            System.out.println("📅 ORDER BY:");
            while (order.next()) {
                System.out.println(order.getInt("id_cita") + " - " + order.getString("fecha"));
            }

        } catch (Exception e) {
            System.out.println("❌ Error: " + e.getMessage());
        }
    }
}
