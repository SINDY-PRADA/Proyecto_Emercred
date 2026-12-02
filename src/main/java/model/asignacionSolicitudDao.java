
package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class asignacionSolicitudDao {

    // REGISTRAR ASIGNACION
    public int add(asignacionSolicitudVo asignacion) {

        String sql = "INSERT INTO asignaciones_solicitud "
                   + "(id_solicitud, id_analista, asignado_por, observacion) "
                   + "VALUES (?, ?, ?, ?)";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, asignacion.getIdSolicitud());
            ps.setLong(2, asignacion.getIdAnalista());

            if (asignacion.getAsignadoPor() > 0) {
                ps.setLong(3, asignacion.getAsignadoPor());
            } else {
                ps.setNull(3, java.sql.Types.BIGINT);
            }

            ps.setString(4, asignacion.getObservacion());

            return ps.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Error al registrar asignacion: " + e.getMessage());
            return 0;
        }
    }

    // LISTAR ASIGNACIONES DE UNA SOLICITUD
    public List<asignacionSolicitudVo> listarPorSolicitud(long idSolicitud) {

        List<asignacionSolicitudVo> lista = new ArrayList<>();

        String sql = "SELECT * FROM asignaciones_solicitud "
                   + "WHERE id_solicitud = ? "
                   + "ORDER BY asignado_en DESC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idSolicitud);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    asignacionSolicitudVo asignacion = new asignacionSolicitudVo();

                    asignacion.setIdAsignacion(rs.getLong("id_asignacion"));
                    asignacion.setIdSolicitud(rs.getLong("id_solicitud"));
                    asignacion.setIdAnalista(rs.getLong("id_analista"));
                    asignacion.setAsignadoPor(rs.getLong("asignado_por"));
                    asignacion.setAsignadoEn(rs.getTimestamp("asignado_en"));
                    asignacion.setFinalizadoEn(rs.getTimestamp("finalizado_en"));
                    asignacion.setObservacion(rs.getString("observacion"));

                    lista.add(asignacion);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al consultar asignaciones: " + e.getMessage());
        }

        return lista;
    }

    // LISTAR SOLICITUDES ASIGNADAS A UN ANALISTA
    public List<asignacionSolicitudVo> listarPorAnalista(long idAnalista) {

        List<asignacionSolicitudVo> lista = new ArrayList<>();

        String sql = "SELECT * FROM asignaciones_solicitud "
                   + "WHERE id_analista = ? "
                   + "AND finalizado_en IS NULL "
                   + "ORDER BY asignado_en DESC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idAnalista);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    asignacionSolicitudVo asignacion = new asignacionSolicitudVo();

                    asignacion.setIdAsignacion(rs.getLong("id_asignacion"));
                    asignacion.setIdSolicitud(rs.getLong("id_solicitud"));
                    asignacion.setIdAnalista(rs.getLong("id_analista"));
                    asignacion.setAsignadoPor(rs.getLong("asignado_por"));
                    asignacion.setAsignadoEn(rs.getTimestamp("asignado_en"));
                    asignacion.setFinalizadoEn(rs.getTimestamp("finalizado_en"));
                    asignacion.setObservacion(rs.getString("observacion"));

                    lista.add(asignacion);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al consultar solicitudes del analista: " + e.getMessage());
        }

        return lista;
    }

    // CONSULTAR SI UNA SOLICITUD YA TIENE ASIGNACION ACTIVA
    public boolean tieneAsignacionActiva(long idSolicitud) {

        String sql = "SELECT COUNT(*) FROM asignaciones_solicitud "
                   + "WHERE id_solicitud = ? "
                   + "AND finalizado_en IS NULL";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idSolicitud);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al verificar asignacion: " + e.getMessage());
        }

        return true;
    }
}