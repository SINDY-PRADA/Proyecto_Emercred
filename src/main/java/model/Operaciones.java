package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class Operaciones {

    // VALIDAR INICIO DE SESIÓN
    public int loguear(String usuario, String password) {

        if (usuario == null || usuario.trim().isEmpty()
                || password == null || password.isEmpty()) {
            return 0;
        }

        int rol = 0;

        String sql = "SELECT r.codigo "
                + "FROM usuarios u "
                + "INNER JOIN roles r ON u.id_rol = r.id_rol "
                + "WHERE u.nombre_usuario = ? "
                + "AND u.password_hash = ? "
                + "AND u.estado = 'ACTIVO'";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, usuario.trim());
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    String codigoRol = rs.getString("codigo");

                    switch (codigoRol) {

                        case "ADMINISTRADOR":
                            rol = 1;
                            break;

                        case "ASESOR_COMERCIAL":
                            rol = 2;
                            break;

                        case "ANALISTA_CREDITO":
                            rol = 3;
                            break;

                        default:
                            rol = 0;
                            break;
                    }
                }
            }

        } catch (SQLException e) {

            System.out.println(
                    "Error al iniciar sesión: " + e.getMessage()
            );
        }

        return rol;
    }

    // OBTENER IDENTIFICADOR DEL USUARIO
    public long obtenerIdUsuario(String usuario) {

        long idUsuario = 0;

        String sql = "SELECT id_usuario "
                + "FROM usuarios "
                + "WHERE nombre_usuario = ? "
                + "AND estado = 'ACTIVO'";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, usuario.trim());

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    idUsuario = rs.getLong("id_usuario");
                }
            }

        } catch (SQLException e) {

            System.out.println(
                    "Error al obtener identificador del usuario: "
                    + e.getMessage()
            );
        }

        return idUsuario;
    }
}