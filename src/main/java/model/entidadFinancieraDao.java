
package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class entidadFinancieraDao {

    // LISTAR ENTIDADES FINANCIERAS ACTIVAS
    public List<entidadFinancieraVo> listar() {

        List<entidadFinancieraVo> lista = new ArrayList<>();

        String sql = "SELECT * FROM entidades_financieras "
                   + "WHERE estado = 'ACTIVA' "
                   + "ORDER BY nombre ASC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(mapearEntidad(rs));
            }

        } catch (SQLException e) {
            System.out.println("Error al listar entidades financieras: " + e.getMessage());
        }

        return lista;
    }

    // LISTAR TODAS LAS ENTIDADES, ACTIVAS E INACTIVAS
    public List<entidadFinancieraVo> listarTodas() {

        List<entidadFinancieraVo> lista = new ArrayList<>();

        String sql = "SELECT * FROM entidades_financieras "
                   + "ORDER BY nombre ASC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(mapearEntidad(rs));
            }

        } catch (SQLException e) {
            System.out.println("Error al listar todas las entidades: " + e.getMessage());
        }

        return lista;
    }

    // BUSCAR ENTIDAD POR ID (SOLO ACTIVAS)
    public entidadFinancieraVo buscarPorId(long idEntidad) {

        entidadFinancieraVo entidad = null;

        String sql = "SELECT * FROM entidades_financieras "
                   + "WHERE id_entidad = ? AND estado = 'ACTIVA'";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idEntidad);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    entidad = mapearEntidad(rs);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al buscar entidad financiera: " + e.getMessage());
        }

        return entidad;
    }

    // BUSCAR ENTIDAD POR ID (ADMINISTRADOR)
    public entidadFinancieraVo buscarPorIdAdmin(long idEntidad) {

        entidadFinancieraVo entidad = null;

        String sql = "SELECT * FROM entidades_financieras "
                   + "WHERE id_entidad = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idEntidad);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    entidad = mapearEntidad(rs);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al buscar entidad para administración: " + e.getMessage());
        }

        return entidad;
    }

    // REGISTRAR ENTIDAD FINANCIERA
    public int registrar(entidadFinancieraVo entidad) {

        String sql = "INSERT INTO entidades_financieras "
                   + "(nombre, nit, telefono, correo, sitio_web, estado) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, entidad.getNombre());
            ps.setString(2, entidad.getNit());
            ps.setString(3, entidad.getTelefono());
            ps.setString(4, entidad.getCorreo());
            ps.setString(5, entidad.getSitioWeb());
            ps.setString(6, entidad.getEstado());

            return ps.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Error al registrar entidad financiera: " + e.getMessage());
            return 0;
        }
    }

    // ACTUALIZAR ENTIDAD FINANCIERA
    public int actualizar(entidadFinancieraVo entidad) {

        String sql = "UPDATE entidades_financieras SET "
                   + "nombre = ?, nit = ?, telefono = ?, "
                   + "correo = ?, sitio_web = ? "
                   + "WHERE id_entidad = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, entidad.getNombre());
            ps.setString(2, entidad.getNit());
            ps.setString(3, entidad.getTelefono());
            ps.setString(4, entidad.getCorreo());
            ps.setString(5, entidad.getSitioWeb());
            ps.setLong(6, entidad.getIdEntidad());

            return ps.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Error al actualizar entidad financiera: " + e.getMessage());
            return 0;
        }
    }

    // CAMBIAR ESTADO DE LA ENTIDAD
    public int cambiarEstado(long idEntidad, String estado) {

        if (!"ACTIVA".equals(estado) && !"INACTIVA".equals(estado)) {
            return 0;
        }

        String sql = "UPDATE entidades_financieras "
                   + "SET estado = ? "
                   + "WHERE id_entidad = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setLong(2, idEntidad);

            return ps.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Error al cambiar estado de entidad: " + e.getMessage());
            return 0;
        }
    }

    // MAPEAR RESULTADO A VO
    private entidadFinancieraVo mapearEntidad(ResultSet rs)
            throws SQLException {

        entidadFinancieraVo entidad = new entidadFinancieraVo();

        entidad.setIdEntidad(rs.getLong("id_entidad"));
        entidad.setNombre(rs.getString("nombre"));
        entidad.setNit(rs.getString("nit"));
        entidad.setTelefono(rs.getString("telefono"));
        entidad.setCorreo(rs.getString("correo"));
        entidad.setSitioWeb(rs.getString("sitio_web"));
        entidad.setEstado(rs.getString("estado"));

        return entidad;
    }
}
