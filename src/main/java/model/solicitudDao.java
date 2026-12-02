
package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.LinkedHashMap;

public class solicitudDao {

    // REGISTRAR SOLICITUD Y SU HISTORIAL INICIAL
    public long registrarConHistorial(solicitudVo solicitud,
                                      long idUsuario) {

        String sqlSolicitud = "INSERT INTO solicitudes_credito "
                + "(codigo_solicitud, id_cliente, id_producto, "
                + "id_asesor, id_estado, monto_solicitado, "
                + "plazo_meses, tasa_interes, observacion_asesor) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        String sqlHistorial = "INSERT INTO historial_solicitud "
                + "(id_solicitud, id_usuario, id_estado_anterior, "
                + "id_estado_nuevo, comentario) "
                + "VALUES (?, ?, NULL, ?, ?)";

        try (Connection conexion = Conexion.conectar()) {

            conexion.setAutoCommit(false);

            try {

                long idSolicitud;

                // GUARDAR SOLICITUD
                try (PreparedStatement ps = conexion.prepareStatement(
                        sqlSolicitud,
                        PreparedStatement.RETURN_GENERATED_KEYS)) {

                    ps.setString(1, solicitud.getCodigoSolicitud());
                    ps.setLong(2, solicitud.getIdCliente());
                    ps.setLong(3, solicitud.getIdProducto());
                    ps.setLong(4, solicitud.getIdAsesor());
                    ps.setLong(5, solicitud.getIdEstado());
                    ps.setBigDecimal(6, solicitud.getMontoSolicitado());
                    ps.setInt(7, solicitud.getPlazoMeses());

                    if (solicitud.getTasaInteres() != null) {
                        ps.setBigDecimal(8, solicitud.getTasaInteres());
                    } else {
                        ps.setNull(8, Types.DECIMAL);
                    }

                    ps.setString(9, solicitud.getObservacionAsesor());

                    int resultado = ps.executeUpdate();

                    if (resultado == 0) {
                        throw new SQLException(
                                "No se pudo registrar la solicitud.");
                    }

                    try (ResultSet rs = ps.getGeneratedKeys()) {

                        if (!rs.next()) {
                            throw new SQLException(
                                    "No se obtuvo el ID de la solicitud.");
                        }

                        idSolicitud = rs.getLong(1);
                    }
                }

                // GUARDAR HISTORIAL INICIAL
                try (PreparedStatement ps = conexion.prepareStatement(
                        sqlHistorial)) {

                    ps.setLong(1, idSolicitud);
                    ps.setLong(2, idUsuario);
                    ps.setLong(3, solicitud.getIdEstado());
                    ps.setString(4, "Solicitud registrada.");

                    ps.executeUpdate();
                }

                // CONFIRMAR AMBAS OPERACIONES
                conexion.commit();

                solicitud.setIdSolicitud(idSolicitud);

                return idSolicitud;

            } catch (SQLException e) {

                conexion.rollback();

                System.out.println(
                        "Error al registrar solicitud e historial: "
                        + e.getMessage());

                return 0;

            } finally {

                conexion.setAutoCommit(true);
            }

        } catch (SQLException e) {

            System.out.println(
                    "Error de conexión al registrar solicitud: "
                    + e.getMessage());

            return 0;
        }
    }


    // LISTAR SOLICITUDES SEGUN EL ROL DEL USUARIO
    public List<solicitudListadoVo> listarPorUsuario(
            int rol, long idUsuario) {

        List<solicitudListadoVo> lista = new ArrayList<>();

        String sql = "SELECT "
                + "s.id_solicitud, "
                + "s.codigo_solicitud, "
                + "c.nombres AS nombres_cliente, "
                + "c.apellidos AS apellidos_cliente, "
                + "c.tipo_documento, "
                + "c.numero_documento, "
                + "e.nombre AS entidad_financiera, "
                + "s.monto_solicitado, "
                + "es.codigo AS estado_codigo, "
                + "es.nombre AS estado_nombre, "
                + "s.fecha_solicitud, "
                + "EXISTS ( "
                + "    SELECT 1 "
                + "    FROM asignaciones_solicitud asi "
                + "    WHERE asi.id_solicitud = s.id_solicitud "
                + "    AND asi.finalizado_en IS NULL "
                + ") AS tiene_asignacion_activa "
                + "FROM solicitudes_credito s "
                + "INNER JOIN clientes c "
                + "ON s.id_cliente = c.id_cliente "
                + "INNER JOIN productos_financieros p "
                + "ON s.id_producto = p.id_producto "
                + "INNER JOIN entidades_financieras e "
                + "ON p.id_entidad = e.id_entidad "
                + "INNER JOIN estados_solicitud es "
                + "ON s.id_estado = es.id_estado ";

        if (rol == 3) {

            sql += "INNER JOIN asignaciones_solicitud a "
                    + "ON s.id_solicitud = a.id_solicitud "
                    + "AND a.id_analista = ? "
                    + "AND a.finalizado_en IS NULL ";

        } else if (rol != 1 && rol != 2) {

            return lista;
        }

        if (rol == 2) {
            sql += "WHERE s.id_asesor = ? ";
        }

        sql += "ORDER BY s.fecha_solicitud DESC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            if (rol == 2 || rol == 3) {
                ps.setLong(1, idUsuario);
            }

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    solicitudListadoVo solicitud =
                            new solicitudListadoVo();

                    solicitud.setIdSolicitud(
                            rs.getLong("id_solicitud"));

                    solicitud.setCodigoSolicitud(
                            rs.getString("codigo_solicitud"));

                    solicitud.setNombresCliente(
                            rs.getString("nombres_cliente"));

                    solicitud.setApellidosCliente(
                            rs.getString("apellidos_cliente"));

                    solicitud.setTipoDocumento(
                            rs.getString("tipo_documento"));

                    solicitud.setNumeroDocumento(
                            rs.getString("numero_documento"));

                    solicitud.setEntidadFinanciera(
                            rs.getString("entidad_financiera"));

                    solicitud.setMontoSolicitado(
                            rs.getBigDecimal("monto_solicitado"));

                    solicitud.setEstadoCodigo(
                            rs.getString("estado_codigo"));

                    solicitud.setEstadoNombre(
                            rs.getString("estado_nombre"));

                    // RECUPERAR FECHA DE REGISTRO
                    solicitud.setFechaSolicitud(
                            rs.getTimestamp("fecha_solicitud"));

                    solicitud.setTieneAsignacionActiva(
                            rs.getBoolean("tiene_asignacion_activa"));

                    lista.add(solicitud);
                }
            }

        } catch (SQLException e) {

            System.out.println(
                    "Error al listar solicitudes: " + e.getMessage());
        }

        return lista;
    }


    // CONSULTAR DETALLE DE UNA SOLICITUD
    public solicitudDetalleVo buscarDetalle(long idSolicitud) {

        String sql = "SELECT "
                + "s.id_solicitud, "
                + "s.codigo_solicitud, "
                + "s.fecha_solicitud, "
                + "s.monto_solicitado, "
                + "s.plazo_meses, "
                + "s.observacion_asesor, "
                + "es.codigo AS estado_codigo, "
                + "es.nombre AS estado_nombre, "
                + "c.nombres AS nombres_cliente, "
                + "c.apellidos AS apellidos_cliente, "
                + "c.tipo_documento, "
                + "c.numero_documento, "
                + "c.correo AS correo_cliente, "
                + "c.telefono AS telefono_cliente, "
                + "e.nombre AS entidad_financiera, "
                + "p.nombre AS producto, "
                + "CONCAT(ua.nombres, ' ', ua.apellidos) AS asesor, "
                + "CONCAT(un.nombres, ' ', un.apellidos) AS analista "
                + "FROM solicitudes_credito s "
                + "INNER JOIN clientes c "
                + "ON s.id_cliente = c.id_cliente "
                + "INNER JOIN productos_financieros p "
                + "ON s.id_producto = p.id_producto "
                + "INNER JOIN entidades_financieras e "
                + "ON p.id_entidad = e.id_entidad "
                + "INNER JOIN estados_solicitud es "
                + "ON s.id_estado = es.id_estado "
                + "INNER JOIN usuarios ua "
                + "ON s.id_asesor = ua.id_usuario "
                + "LEFT JOIN asignaciones_solicitud a "
                + "ON s.id_solicitud = a.id_solicitud "
                + "AND a.finalizado_en IS NULL "
                + "LEFT JOIN usuarios un "
                + "ON a.id_analista = un.id_usuario "
                + "WHERE s.id_solicitud = ? "
                + "ORDER BY a.asignado_en DESC "
                + "LIMIT 1";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idSolicitud);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    solicitudDetalleVo detalle =
                            new solicitudDetalleVo();

                    detalle.setIdSolicitud(
                            rs.getLong("id_solicitud"));

                    detalle.setCodigoSolicitud(
                            rs.getString("codigo_solicitud"));

                    detalle.setFechaSolicitud(
                            rs.getTimestamp("fecha_solicitud"));

                    detalle.setEstadoCodigo(
                            rs.getString("estado_codigo"));

                    detalle.setEstadoNombre(
                            rs.getString("estado_nombre"));

                    detalle.setNombresCliente(
                            rs.getString("nombres_cliente"));

                    detalle.setApellidosCliente(
                            rs.getString("apellidos_cliente"));

                    detalle.setTipoDocumento(
                            rs.getString("tipo_documento"));

                    detalle.setNumeroDocumento(
                            rs.getString("numero_documento"));

                    detalle.setCorreoCliente(
                            rs.getString("correo_cliente"));

                    detalle.setTelefonoCliente(
                            rs.getString("telefono_cliente"));

                    detalle.setEntidadFinanciera(
                            rs.getString("entidad_financiera"));

                    detalle.setProducto(
                            rs.getString("producto"));

                    detalle.setMontoSolicitado(
                            rs.getBigDecimal("monto_solicitado"));

                    detalle.setPlazoMeses(
                            rs.getInt("plazo_meses"));

                    detalle.setAsesor(
                            rs.getString("asesor"));

                    detalle.setAnalista(
                            rs.getString("analista"));

                    detalle.setObservacionAsesor(
                            rs.getString("observacion_asesor"));

                    return detalle;
                }
            }

        } catch (SQLException e) {

            System.out.println(
                    "Error al consultar detalle de solicitud: "
                    + e.getMessage());
        }

        return null;
    }


    // ACTUALIZAR ESTADO Y REGISTRAR EL CAMBIO EN EL HISTORIAL
    public boolean actualizarEstadoConHistorial(
            long idSolicitud,
            long idEstadoNuevo,
            long idUsuario,
            String comentario) {

        String sqlConsultar =
                "SELECT id_estado FROM solicitudes_credito "
                + "WHERE id_solicitud = ? FOR UPDATE";

        String sqlActualizar =
                "UPDATE solicitudes_credito "
                + "SET id_estado = ? "
                + "WHERE id_solicitud = ?";

        String sqlHistorial =
                "INSERT INTO historial_solicitud "
                + "(id_solicitud, id_usuario, id_estado_anterior, "
                + "id_estado_nuevo, comentario) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection conexion = Conexion.conectar()) {

            conexion.setAutoCommit(false);

            try {

                long idEstadoAnterior;

                // CONSULTAR ESTADO ACTUAL
                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlConsultar)) {

                    ps.setLong(1, idSolicitud);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (!rs.next()) {
                            conexion.rollback();
                            return false;
                        }

                        idEstadoAnterior = rs.getLong("id_estado");
                    }
                }

                // EVITAR REGISTRAR EL MISMO ESTADO
                if (idEstadoAnterior == idEstadoNuevo) {
                    conexion.rollback();
                    return false;
                }

                // ACTUALIZAR ESTADO DE LA SOLICITUD
                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlActualizar)) {

                    ps.setLong(1, idEstadoNuevo);
                    ps.setLong(2, idSolicitud);

                    if (ps.executeUpdate() == 0) {
                        conexion.rollback();
                        return false;
                    }
                }

                // REGISTRAR MOVIMIENTO EN EL HISTORIAL
                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlHistorial)) {

                    ps.setLong(1, idSolicitud);
                    ps.setLong(2, idUsuario);
                    ps.setLong(3, idEstadoAnterior);
                    ps.setLong(4, idEstadoNuevo);
                    ps.setString(5, comentario);

                    ps.executeUpdate();
                }

                // CONFIRMAR AMBAS OPERACIONES
                conexion.commit();

                return true;

            } catch (SQLException e) {

                conexion.rollback();

                System.out.println(
                        "Error al actualizar estado e historial: "
                        + e.getMessage());

                return false;

            } finally {

                conexion.setAutoCommit(true);
            }

        } catch (SQLException e) {

            System.out.println(
                    "Error de conexión al actualizar estado: "
                    + e.getMessage());

            return false;
        }
    }


    // CONSULTAR INDICADORES GENERALES DEL DASHBOARD ADMINISTRADOR
    public dashboardAdminVo consultarIndicadoresAdmin() {

        dashboardAdminVo dashboard = new dashboardAdminVo();

        String sql = "SELECT "
                + "COUNT(*) AS total, "
                + "SUM(CASE WHEN es.codigo = 'PENDIENTE' THEN 1 ELSE 0 END) AS pendientes, "
                + "SUM(CASE WHEN es.codigo = 'EN_REVISION' THEN 1 ELSE 0 END) AS en_revision, "
                + "SUM(CASE WHEN es.codigo = 'APROBADO' THEN 1 ELSE 0 END) AS aprobadas, "
                + "SUM(CASE WHEN es.codigo = 'RECHAZADO' THEN 1 ELSE 0 END) AS rechazadas "
                + "FROM solicitudes_credito s "
                + "INNER JOIN estados_solicitud es "
                + "ON s.id_estado = es.id_estado";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {

                dashboard.setTotalSolicitudes(rs.getInt("total"));
                dashboard.setPendientes(rs.getInt("pendientes"));
                dashboard.setEnRevision(rs.getInt("en_revision"));
                dashboard.setAprobadas(rs.getInt("aprobadas"));
                dashboard.setRechazadas(rs.getInt("rechazadas"));
            }

        } catch (SQLException e) {

            System.out.println(
                    "Error al consultar indicadores del administrador: "
                    + e.getMessage());
        }

        return dashboard;
    }


    // CONSULTAR SOLICITUDES DE LOS ULTIMOS SEIS MESES
    public Map<String, Integer> consultarSolicitudesUltimosSeisMeses() {

        Map<String, Integer> resultados = new LinkedHashMap<>();

        String sql = "SELECT "
                + "DATE_FORMAT(fecha_solicitud, '%Y-%m') AS periodo, "
                + "COUNT(*) AS cantidad "
                + "FROM solicitudes_credito "
                + "WHERE fecha_solicitud >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH) "
                + "GROUP BY DATE_FORMAT(fecha_solicitud, '%Y-%m') "
                + "ORDER BY periodo ASC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                resultados.put(
                        rs.getString("periodo"),
                        rs.getInt("cantidad"));
            }

        } catch (SQLException e) {

            System.out.println(
                    "Error al consultar solicitudes por mes: "
                    + e.getMessage());
        }

        return resultados;
    }


    // CONSULTAR INDICADORES DE SOLICITUDES DEL ASESOR
    public dashboardAsesorVo consultarIndicadoresAsesor(long idAsesor) {

        dashboardAsesorVo dashboard = new dashboardAsesorVo();

        String sql = "SELECT "
                + "COUNT(*) AS total, "
                + "SUM(CASE WHEN es.codigo = 'PENDIENTE' "
                + "THEN 1 ELSE 0 END) AS pendientes, "
                + "SUM(CASE WHEN es.codigo = 'EN_REVISION' "
                + "THEN 1 ELSE 0 END) AS en_revision, "
                + "SUM(CASE WHEN es.codigo = 'APROBADO' "
                + "THEN 1 ELSE 0 END) AS aprobadas, "
                + "SUM(CASE WHEN es.codigo = 'RECHAZADO' "
                + "THEN 1 ELSE 0 END) AS rechazadas "
                + "FROM solicitudes_credito s "
                + "INNER JOIN estados_solicitud es "
                + "ON s.id_estado = es.id_estado "
                + "WHERE s.id_asesor = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idAsesor);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    int pendientes = rs.getInt("pendientes");
                    int enRevision = rs.getInt("en_revision");

                    dashboard.setSolicitudesRegistradas(
                            rs.getInt("total"));

                    dashboard.setSolicitudesPendientes(pendientes);

                    dashboard.setSolicitudesEnRevision(enRevision);

                    dashboard.setSolicitudesEnProceso(
                            pendientes + enRevision);

                    dashboard.setSolicitudesAprobadas(
                            rs.getInt("aprobadas"));

                    dashboard.setSolicitudesRechazadas(
                            rs.getInt("rechazadas"));
                }
            }

        } catch (SQLException e) {

            System.out.println(
                    "Error al consultar indicadores del asesor: "
                    + e.getMessage());
        }

        return dashboard;
    }
}
