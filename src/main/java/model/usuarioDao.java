
package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class usuarioDao {

    // AGREGAR USUARIO
    public int add(usuarioVo usuario) throws SQLException {

        String sql = "INSERT INTO usuarios "
                + "(id_rol, nombres, apellidos, tipo_documento, "
                + "numero_documento, correo, nombre_usuario, "
                + "password_hash, telefono, estado) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, usuario.getIdRol());
            ps.setString(2, usuario.getNombres());
            ps.setString(3, usuario.getApellidos());
            ps.setString(4, usuario.getTipoDocumento());
            ps.setString(5, usuario.getNumeroDocumento());
            ps.setString(6, usuario.getCorreo());
            ps.setString(7, usuario.getNombreUsuario());
            ps.setString(8, usuario.getPasswordHash());
            ps.setString(9, usuario.getTelefono());
            ps.setString(10, usuario.getEstado());

            return ps.executeUpdate();
        }
    }

    // LISTAR USUARIOS
    public List<usuarioVo> listar() throws SQLException {

        List<usuarioVo> usuarios = new ArrayList<>();

        String sql = "SELECT u.*, r.codigo, r.nombre "
                + "FROM usuarios u "
                + "INNER JOIN roles r ON u.id_rol = r.id_rol "
                + "ORDER BY u.id_usuario DESC";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                usuarioVo usuario = new usuarioVo();

                usuario.setIdUsuario(rs.getLong("id_usuario"));
                usuario.setIdRol(rs.getLong("id_rol"));
                usuario.setNombres(rs.getString("nombres"));
                usuario.setApellidos(rs.getString("apellidos"));
                usuario.setTipoDocumento(rs.getString("tipo_documento"));
                usuario.setNumeroDocumento(rs.getString("numero_documento"));
                usuario.setCorreo(rs.getString("correo"));
                usuario.setNombreUsuario(rs.getString("nombre_usuario"));
                usuario.setPasswordHash(rs.getString("password_hash"));
                usuario.setTelefono(rs.getString("telefono"));
                usuario.setEstado(rs.getString("estado"));
                usuario.setCodigoRol(rs.getString("codigo"));
                usuario.setNombreRol(rs.getString("nombre"));

                usuarios.add(usuario);
            }
        }

        return usuarios;
    }

    // CONSULTAR USUARIO POR ID
    public List<usuarioVo> listarUsuarios(long idUsuario)
            throws SQLException {

        List<usuarioVo> usuarios = new ArrayList<>();

        String sql = "SELECT u.*, r.codigo, r.nombre "
                + "FROM usuarios u "
                + "INNER JOIN roles r ON u.id_rol = r.id_rol "
                + "WHERE u.id_usuario = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, idUsuario);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    usuarioVo usuario = new usuarioVo();

                    usuario.setIdUsuario(rs.getLong("id_usuario"));
                    usuario.setIdRol(rs.getLong("id_rol"));
                    usuario.setNombres(rs.getString("nombres"));
                    usuario.setApellidos(rs.getString("apellidos"));
                    usuario.setTipoDocumento(rs.getString("tipo_documento"));
                    usuario.setNumeroDocumento(rs.getString("numero_documento"));
                    usuario.setCorreo(rs.getString("correo"));
                    usuario.setNombreUsuario(rs.getString("nombre_usuario"));
                    usuario.setPasswordHash(rs.getString("password_hash"));
                    usuario.setTelefono(rs.getString("telefono"));
                    usuario.setEstado(rs.getString("estado"));
                    usuario.setCodigoRol(rs.getString("codigo"));
                    usuario.setNombreRol(rs.getString("nombre"));

                    usuarios.add(usuario);
                }
            }
        }

        return usuarios;
    }

    // ACTUALIZAR USUARIO
    // Si la contraseña llega vacía, conserva la anterior.
    public int actualizar(usuarioVo usuario) throws SQLException {

        String sql = "UPDATE usuarios SET "
                + "id_rol = ?, nombres = ?, apellidos = ?, "
                + "tipo_documento = ?, numero_documento = ?, "
                + "correo = ?, nombre_usuario = ?, "
                + "password_hash = COALESCE(NULLIF(?, ''), password_hash), "
                + "telefono = ?, estado = ? "
                + "WHERE id_usuario = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, usuario.getIdRol());
            ps.setString(2, usuario.getNombres());
            ps.setString(3, usuario.getApellidos());
            ps.setString(4, usuario.getTipoDocumento());
            ps.setString(5, usuario.getNumeroDocumento());
            ps.setString(6, usuario.getCorreo());
            ps.setString(7, usuario.getNombreUsuario());
            ps.setString(8, usuario.getPasswordHash());
            ps.setString(9, usuario.getTelefono());
            ps.setString(10, usuario.getEstado());
            ps.setLong(11, usuario.getIdUsuario());

            return ps.executeUpdate();
        }
    }

    // ELIMINACION LOGICA: CAMBIAR A INACTIVO
    public int eliminar(long idUsuario) throws SQLException {

        String sql = "UPDATE usuarios SET estado = 'INACTIVO' "
                + "WHERE id_usuario = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, idUsuario);

            return ps.executeUpdate();
        }
    }

    // CAMBIAR ESTADO DEL USUARIO
    public int estado(long idUsuario, String estado)
            throws SQLException {

        String sql = "UPDATE usuarios SET estado = ? "
                + "WHERE id_usuario = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setLong(2, idUsuario);

            return ps.executeUpdate();
        }
    }

    // LISTAR ANALISTAS DE CREDITO ACTIVOS
public List<usuarioVo> listarAnalistasActivos() throws SQLException {

    List<usuarioVo> analistas = new ArrayList<>();

    String sql = "SELECT id_usuario, id_rol, nombres, apellidos, "
               + "correo, nombre_usuario, estado "
               + "FROM usuarios "
               + "WHERE id_rol = 3 "
               + "AND estado = 'ACTIVO' "
               + "ORDER BY nombres ASC";

    try (Connection con = Conexion.conectar();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        System.out.println("================================");
        System.out.println("PRUEBA DE ANALISTAS ACTIVOS");
        System.out.println("Base de datos: " + con.getCatalog());

        while (rs.next()) {

            usuarioVo usuario = new usuarioVo();

            usuario.setIdUsuario(rs.getLong("id_usuario"));
            usuario.setIdRol(rs.getLong("id_rol"));
            usuario.setNombres(rs.getString("nombres"));
            usuario.setApellidos(rs.getString("apellidos"));
            usuario.setCorreo(rs.getString("correo"));
            usuario.setNombreUsuario(rs.getString("nombre_usuario"));
            usuario.setEstado(rs.getString("estado"));

            analistas.add(usuario);

            System.out.println(
                "Analista encontrado: "
                + usuario.getNombreUsuario()
                + " | ID: " + usuario.getIdUsuario()
                + " | Estado: " + usuario.getEstado()
            );
        }

        System.out.println("Total de analistas: " + analistas.size());
        System.out.println("================================");
    }

    return analistas;
    }

}