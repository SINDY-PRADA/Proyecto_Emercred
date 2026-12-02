package model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    private static final String bbdd =
        "jdbc:mysql://localhost:3306/db_emercred?useSSL=false&serverTimezone=America/Bogota&allowPublicKeyRetrieval=true";

    private static final String usuario = "root";
    private static final String clave = "";

    public static Connection conectar() throws SQLException {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("No se encontró el driver de MySQL", e);
        }

        Connection con = DriverManager.getConnection(
            bbdd, usuario, clave
        );

        System.out.println("Conexión exitosa con db_emercred");

        return con;
    }

    public static Connection getConexion() throws SQLException {
        return conectar();
    }
}