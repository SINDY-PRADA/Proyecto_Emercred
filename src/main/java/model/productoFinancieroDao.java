
package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class productoFinancieroDao {

    // LISTAR PRODUCTOS FINANCIEROS ACTIVOS
    public List<productoFinancieroVo> listar() {

        List<productoFinancieroVo> lista = new ArrayList<>();

        String sql = "SELECT * FROM productos_financieros "
                   + "WHERE estado = 'ACTIVO' "
                   + "ORDER BY nombre ASC";

        return ejecutarConsulta(sql, null);
    }

    // LISTAR PRODUCTOS ACTIVOS POR ENTIDAD
    public List<productoFinancieroVo> listarPorEntidad(long idEntidad) {

        String sql = "SELECT * FROM productos_financieros "
                   + "WHERE id_entidad = ? AND estado = 'ACTIVO' "
                   + "ORDER BY nombre ASC";

        return ejecutarConsulta(sql, idEntidad);
    }

    // LISTAR TODOS LOS PRODUCTOS (ADMINISTRADOR)
    public List<productoFinancieroVo> listarTodos() {

        String sql = "SELECT * FROM productos_financieros "
                   + "ORDER BY nombre ASC";

        return ejecutarConsulta(sql, null);
    }

    // BUSCAR PRODUCTO ACTIVO POR ID
    public productoFinancieroVo buscarPorId(long idProducto) {

        String sql = "SELECT * FROM productos_financieros "
                   + "WHERE id_producto = ? AND estado = 'ACTIVO'";

        return ejecutarBusqueda(sql, idProducto);
    }

    // BUSCAR PRODUCTO POR ID INCLUYENDO INACTIVOS
    public productoFinancieroVo buscarPorIdAdmin(long idProducto) {

        String sql = "SELECT * FROM productos_financieros "
                   + "WHERE id_producto = ?";

        return ejecutarBusqueda(sql, idProducto);
    }

    // REGISTRAR PRODUCTO
    public int registrar(productoFinancieroVo producto) {

        String sql = "INSERT INTO productos_financieros "
                   + "(id_entidad, nombre, descripcion, monto_minimo, "
                   + "monto_maximo, plazo_minimo_meses, "
                   + "plazo_maximo_meses, estado) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, producto.getIdEntidad());
            ps.setString(2, producto.getNombre());
            ps.setString(3, producto.getDescripcion());
            ps.setBigDecimal(4, producto.getMontoMinimo());
            ps.setBigDecimal(5, producto.getMontoMaximo());

            ps.setObject(6, producto.getPlazoMinimoMeses() > 0
                    ? producto.getPlazoMinimoMeses() : null);

            ps.setObject(7, producto.getPlazoMaximoMeses() > 0
                    ? producto.getPlazoMaximoMeses() : null);

            ps.setString(8, producto.getEstado());

            return ps.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Error al registrar producto: " + e.getMessage());
            return 0;
        }
    }

    // ACTUALIZAR PRODUCTO
    public int actualizar(productoFinancieroVo producto) {

        String sql = "UPDATE productos_financieros SET "
                   + "id_entidad = ?, nombre = ?, descripcion = ?, "
                   + "monto_minimo = ?, monto_maximo = ?, "
                   + "plazo_minimo_meses = ?, plazo_maximo_meses = ? "
                   + "WHERE id_producto = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, producto.getIdEntidad());
            ps.setString(2, producto.getNombre());
            ps.setString(3, producto.getDescripcion());
            ps.setBigDecimal(4, producto.getMontoMinimo());
            ps.setBigDecimal(5, producto.getMontoMaximo());

            ps.setObject(6, producto.getPlazoMinimoMeses() > 0
                    ? producto.getPlazoMinimoMeses() : null);

            ps.setObject(7, producto.getPlazoMaximoMeses() > 0
                    ? producto.getPlazoMaximoMeses() : null);

            ps.setLong(8, producto.getIdProducto());

            return ps.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Error al actualizar producto: " + e.getMessage());
            return 0;
        }
    }

    // CAMBIAR ESTADO DEL PRODUCTO
    public int cambiarEstado(long idProducto, String estado) {

        if (!"ACTIVO".equals(estado) && !"INACTIVO".equals(estado)) {
            return 0;
        }

        String sql = "UPDATE productos_financieros "
                   + "SET estado = ? WHERE id_producto = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setLong(2, idProducto);

            return ps.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Error al cambiar estado del producto: "
                    + e.getMessage());
            return 0;
        }
    }

    // MÉTODO INTERNO PARA LISTAR PRODUCTOS
    private List<productoFinancieroVo> ejecutarConsulta(
            String sql, Long idEntidad) {

        List<productoFinancieroVo> lista = new ArrayList<>();

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            if (idEntidad != null) {
                ps.setLong(1, idEntidad);
            }

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    lista.add(mapearProducto(rs));
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al consultar productos: " + e.getMessage());
        }

        return lista;
    }

    // MÉTODO INTERNO PARA BUSCAR UN PRODUCTO
    private productoFinancieroVo ejecutarBusqueda(
            String sql, long idProducto) {

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idProducto);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return mapearProducto(rs);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al buscar producto: " + e.getMessage());
        }

        return null;
    }

    // CONVERTIR RESULTADO SQL A OBJETO
    private productoFinancieroVo mapearProducto(ResultSet rs)
            throws SQLException {

        productoFinancieroVo producto = new productoFinancieroVo();

        producto.setIdProducto(rs.getLong("id_producto"));
        producto.setIdEntidad(rs.getLong("id_entidad"));
        producto.setNombre(rs.getString("nombre"));
        producto.setDescripcion(rs.getString("descripcion"));
        producto.setMontoMinimo(rs.getBigDecimal("monto_minimo"));
        producto.setMontoMaximo(rs.getBigDecimal("monto_maximo"));
        producto.setPlazoMinimoMeses(rs.getInt("plazo_minimo_meses"));
        producto.setPlazoMaximoMeses(rs.getInt("plazo_maximo_meses"));
        producto.setEstado(rs.getString("estado"));

        return producto;
    }
}
