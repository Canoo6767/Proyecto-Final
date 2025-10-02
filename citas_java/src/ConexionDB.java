import java.sql.*;

public class ConexionDB {
    public static Connection conectar() {
        try {
            Class.forName("org.mariadb.jdbc.Driver");
            return DriverManager.getConnection(
                "jdbc:mariadb://localhost:3306/citas_medicas", "root", "nueva_contraseña_segura");
        } catch (Exception e) {
            System.out.println("❌ Error de conexión: " + e.getMessage());
            return null;
        }
    }
}
