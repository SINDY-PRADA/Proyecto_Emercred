package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class historialSolicitudDao {

    // REGISTRAR UN CAMBIO EN EL HISTORIAL
    public int add(historialSolicitudVo historial) {

        String sql = "INSERT INTO historial_solicitud "
                   + "(id_solicitud, id_usuario, id_estado_anterior, "
                   + "id_estado_nuevo, comentario) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, historial.getIdSolicitud());

            if (historial.getIdUsuario() > 0) {
                ps.setLong(2, historial.getIdUsuario());
            } else {
                ps.setNull(2, java.sql.Types.BIGINT);
            }

            if (historial.getIdEstadoAnterior() > 0) {
                ps.setLong(3, historial.getIdEstadoAnterior());
            } else {
                ps.setNull(3, java.sql.Types.BIGINT);
            }

            ps.setLong(4, historial.getIdEstadoNuevo());
            ps.setString(5, historial.getComentario());

            return ps.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Error al registrar historial: " + e.getMessage());
            return 0;
        }
    }

    // CONSULTAR HISTORIAL DE UNA SOLICITUD
    public List<historialSolicitudVo> listarPorSolicitud(long idSolicitud) {

        List<historialSolicitudVo> lista = new ArrayList<>();

        String sql = "SELECT * FROM historial_solicitud "
                   + "WHERE id_solicitud = ? "
                   + "ORDER BY fecha_cambio DESC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idSolicitud);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    historialSolicitudVo historial = new historialSolicitudVo();

                    historial.setIdHistorial(rs.getLong("id_historial"));
                    historial.setIdSolicitud(rs.getLong("id_solicitud"));
                    historial.setIdUsuario(rs.getLong("id_usuario"));
                    historial.setIdEstadoAnterior(rs.getLong("id_estado_anterior"));
                    historial.setIdEstadoNuevo(rs.getLong("id_estado_nuevo"));
                    historial.setComentario(rs.getString("comentario"));
                    historial.setFechaCambio(rs.getTimestamp("fecha_cambio"));

                    lista.add(historial);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al consultar historial: " + e.getMessage());
        }

        return lista;
    }

    // CONSULTAR HISTORIAL CON NOMBRES DE USUARIOS Y ESTADOS
    public List<historialSolicitudDetalleVo> listarDetallePorSolicitud(
            long idSolicitud) {

        List<historialSolicitudDetalleVo> lista = new ArrayList<>();

        String sql = "SELECT "
                   + "h.id_historial, "
                   + "CASE "
                   + "WHEN u.id_usuario IS NULL THEN 'Sistema' "
                   + "ELSE CONCAT(u.nombres, ' ', u.apellidos) "
                   + "END AS usuario, "
                   + "COALESCE(ea.nombre, 'Registro inicial') AS estado_anterior, "
                   + "en.nombre AS estado_nuevo, "
                   + "h.comentario, "
                   + "h.fecha_cambio "
                   + "FROM historial_solicitud h "
                   + "LEFT JOIN usuarios u ON h.id_usuario = u.id_usuario "
                   + "LEFT JOIN estados_solicitud ea "
                   + "ON h.id_estado_anterior = ea.id_estado "
                   + "INNER JOIN estados_solicitud en "
                   + "ON h.id_estado_nuevo = en.id_estado "
                   + "WHERE h.id_solicitud = ? "
                   + "ORDER BY h.fecha_cambio ASC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idSolicitud);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    historialSolicitudDetalleVo historial =
                            new historialSolicitudDetalleVo();

                    historial.setIdHistorial(rs.getLong("id_historial"));
                    historial.setUsuario(rs.getString("usuario"));
                    historial.setEstadoAnterior(
                            rs.getString("estado_anterior"));
                    historial.setEstadoNuevo(
                            rs.getString("estado_nuevo"));
                    historial.setComentario(rs.getString("comentario"));
                    historial.setFechaCambio(
                            rs.getTimestamp("fecha_cambio"));

                    lista.add(historial);
                }
            }

        } catch (SQLException e) {
            System.out.println(
                    "Error al consultar detalle del historial: "
                    + e.getMessage());
        }

        return lista;
    }

    // CONSULTAR ACTIVIDAD RECIENTE DE LAS SOLICITUDES DEL ASESOR
    public List<historialSolicitudDetalleVo> listarActividadRecientePorAsesor(
            long idAsesor) {

        List<historialSolicitudDetalleVo> lista = new ArrayList<>();

        String sql = "SELECT "
                + "h.id_historial, "
                + "s.codigo_solicitud, "
                + "CASE "
                + "WHEN u.id_usuario IS NULL THEN 'Sistema' "
                + "ELSE CONCAT(u.nombres, ' ', u.apellidos) "
                + "END AS usuario, "
                + "COALESCE(ea.nombre, 'Registro inicial') AS estado_anterior, "
                + "en.nombre AS estado_nuevo, "
                + "h.comentario, "
                + "h.fecha_cambio "
                + "FROM historial_solicitud h "
                + "INNER JOIN solicitudes_credito s "
                + "ON h.id_solicitud = s.id_solicitud "
                + "LEFT JOIN usuarios u "
                + "ON h.id_usuario = u.id_usuario "
                + "LEFT JOIN estados_solicitud ea "
                + "ON h.id_estado_anterior = ea.id_estado "
                + "INNER JOIN estados_solicitud en "
                + "ON h.id_estado_nuevo = en.id_estado "
                + "WHERE s.id_asesor = ? "
                + "ORDER BY h.fecha_cambio DESC "
                + "LIMIT 8";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idAsesor);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    historialSolicitudDetalleVo historial =
                            new historialSolicitudDetalleVo();

                    historial.setIdHistorial(
                            rs.getLong("id_historial"));

                    historial.setCodigoSolicitud(
                            rs.getString("codigo_solicitud"));

                    historial.setUsuario(
                            rs.getString("usuario"));

                    historial.setEstadoAnterior(
                            rs.getString("estado_anterior"));

                    historial.setEstadoNuevo(
                            rs.getString("estado_nuevo"));

                    historial.setComentario(
                            rs.getString("comentario"));

                    historial.setFechaCambio(
                            rs.getTimestamp("fecha_cambio"));

                    lista.add(historial);
                }
            }

        } catch (SQLException e) {

            System.out.println(
                    "Error al consultar actividad reciente del asesor: "
                    + e.getMessage());
        }

        return lista;
    }
}