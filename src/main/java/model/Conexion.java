package model;
 
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
 
public class Conexion {
 
    private static final String bbdd = System.getenv("DB_URL");
    private static final String usuario = System.getenv("DB_USER");
    private static final String clave = System.getenv("DB_PASSWORD");
 
    public static Connection conectar() throws SQLException {
        if (bbdd == null || bbdd.trim().isEmpty()
                || usuario == null || usuario.trim().isEmpty()
                || clave == null || clave.isEmpty()) {
            throw new SQLException(
                "Configure DB_URL, DB_USER y DB_PASSWORD en las variables de entorno."
            );
        }
 
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("No se encontró el controlador de MySQL.", e);
        }
 
        return DriverManager.getConnection(bbdd, usuario, clave);
    }
 
    public static Connection getConexion() throws SQLException {
        return conectar();
    }
}
