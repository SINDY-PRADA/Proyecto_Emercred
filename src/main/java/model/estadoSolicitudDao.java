package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class estadoSolicitudDao {

    // LISTAR TODOS LOS ESTADOS
    public List<estadoSolicitudVo> listar() {

        List<estadoSolicitudVo> lista = new ArrayList<>();

        String sql = "SELECT * FROM estados_solicitud ORDER BY orden ASC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                estadoSolicitudVo estado = new estadoSolicitudVo();

                estado.setIdEstado(rs.getLong("id_estado"));
                estado.setCodigo(rs.getString("codigo"));
                estado.setNombre(rs.getString("nombre"));
                estado.setDescripcion(rs.getString("descripcion"));
                estado.setEstadoFinal(rs.getBoolean("estado_final"));
                estado.setOrden(rs.getInt("orden"));

                lista.add(estado);
            }

        } catch (SQLException e) {
            System.out.println("Error al listar estados: " + e.getMessage());
        }

        return lista;
    }

    // BUSCAR ESTADO POR CODIGO
    public estadoSolicitudVo buscarPorCodigo(String codigo) {

        estadoSolicitudVo estado = null;

        String sql = "SELECT * FROM estados_solicitud WHERE codigo = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, codigo);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    estado = new estadoSolicitudVo();

                    estado.setIdEstado(rs.getLong("id_estado"));
                    estado.setCodigo(rs.getString("codigo"));
                    estado.setNombre(rs.getString("nombre"));
                    estado.setDescripcion(rs.getString("descripcion"));
                    estado.setEstadoFinal(rs.getBoolean("estado_final"));
                    estado.setOrden(rs.getInt("orden"));
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al buscar estado: " + e.getMessage());
        }

        return estado;
    }

    // BUSCAR ESTADO POR ID
    public estadoSolicitudVo buscarPorId(long idEstado) {

        estadoSolicitudVo estado = null;

        String sql = "SELECT * FROM estados_solicitud WHERE id_estado = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idEstado);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    estado = new estadoSolicitudVo();

                    estado.setIdEstado(rs.getLong("id_estado"));
                    estado.setCodigo(rs.getString("codigo"));
                    estado.setNombre(rs.getString("nombre"));
                    estado.setDescripcion(rs.getString("descripcion"));
                    estado.setEstadoFinal(rs.getBoolean("estado_final"));
                    estado.setOrden(rs.getInt("orden"));
                }
            }

        } catch (SQLException e) {

            System.out.println(
                    "Error al buscar estado por ID: " + e.getMessage());
        }

        return estado;
    }
}