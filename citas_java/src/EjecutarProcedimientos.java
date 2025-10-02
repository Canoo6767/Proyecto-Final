import java.sql.*;

public class EjecutarProcedimientos {
    public static void main(String[] args) {
        try (Connection conn = ConexionDB.conectar()) {
            // Ventas diarias
            PreparedStatement ventas = conn.prepareStatement("CALL calcular_ventas_diarias(?)");
            ventas.setString(1, "2025-10-01");
            ResultSet rs1 = ventas.executeQuery();
            System.out.println("📊 Ventas del día:");
            while (rs1.next()) {
                System.out.println("Monto: " + rs1.getDouble("monto"));
            }

            // Clientes primer trimestre
            PreparedStatement clientes = conn.prepareStatement("CALL reporte_clientes_trimestre()");
            ResultSet rs2 = clientes.executeQuery();
            System.out.println("👥 Clientes vigentes:");
            while (rs2.next()) {
                System.out.println(rs2.getString("nombre") + " - " + rs2.getString("correo"));
            }

        } catch (Exception e) {
            System.out.println("❌ Error: " + e.getMessage());
        }
    }
}
