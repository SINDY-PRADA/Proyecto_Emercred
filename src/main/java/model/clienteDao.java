package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class clienteDao {

    // REGISTRAR CLIENTE
    public int add(clienteVo cliente) {

        String sql = "INSERT INTO clientes "
                + "(id_ciudad, tipo_documento, numero_documento, nombres, "
                + "apellidos, correo, telefono, direccion, creado_por) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (cliente.getIdCiudad() > 0) {
                ps.setInt(1, cliente.getIdCiudad());
            } else {
                ps.setNull(1, java.sql.Types.INTEGER);
            }

            ps.setString(2, cliente.getTipoDocumento());
            ps.setString(3, cliente.getNumeroDocumento());
            ps.setString(4, cliente.getNombres());
            ps.setString(5, cliente.getApellidos());
            ps.setString(6, cliente.getCorreo());
            ps.setString(7, cliente.getTelefono());
            ps.setString(8, cliente.getDireccion());

            if (cliente.getRegistradoPor() > 0) {
                ps.setLong(9, cliente.getRegistradoPor());
            } else {
                ps.setNull(9, java.sql.Types.BIGINT);
            }

            return ps.executeUpdate();

        } catch (SQLException e) {
            System.out.println("ERROR AL REGISTRAR CLIENTE:");
            e.printStackTrace();
            return 0;
        }
    }

    // LISTAR TODOS LOS CLIENTES
    public List<clienteVo> listar() {

        List<clienteVo> lista = new ArrayList<>();

        String sql = "SELECT c.*, ci.nombre AS nombre_ciudad, "
                + "ci.departamento "
                + "FROM clientes c "
                + "LEFT JOIN ciudades ci ON c.id_ciudad = ci.id_ciudad "
                + "ORDER BY c.id_cliente DESC";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                clienteVo cliente = new clienteVo();

                cliente.setIdCliente(rs.getLong("id_cliente"));
                cliente.setIdCiudad(rs.getInt("id_ciudad"));
                cliente.setTipoDocumento(rs.getString("tipo_documento"));
                cliente.setNumeroDocumento(rs.getString("numero_documento"));
                cliente.setNombres(rs.getString("nombres"));
                cliente.setApellidos(rs.getString("apellidos"));
                cliente.setCorreo(rs.getString("correo"));
                cliente.setTelefono(rs.getString("telefono"));
                cliente.setDireccion(rs.getString("direccion"));
                cliente.setEstado(rs.getString("estado"));
                cliente.setRegistradoPor(rs.getLong("creado_por"));
                cliente.setNombreCiudad(rs.getString("nombre_ciudad"));
                cliente.setDepartamento(rs.getString("departamento"));

                lista.add(cliente);
            }

        } catch (SQLException e) {
            System.out.println("Error al listar clientes: " + e.getMessage());
        }

        return lista;
    }

    // CONSULTAR CLIENTE POR ID
    public clienteVo buscarPorId(long idCliente) {

        clienteVo cliente = null;

        String sql = "SELECT c.*, ci.nombre AS nombre_ciudad, "
                + "ci.departamento "
                + "FROM clientes c "
                + "LEFT JOIN ciudades ci ON c.id_ciudad = ci.id_ciudad "
                + "WHERE c.id_cliente = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, idCliente);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    cliente = new clienteVo();

                    cliente.setIdCliente(rs.getLong("id_cliente"));
                    cliente.setIdCiudad(rs.getInt("id_ciudad"));
                    cliente.setTipoDocumento(rs.getString("tipo_documento"));
                    cliente.setNumeroDocumento(rs.getString("numero_documento"));
                    cliente.setNombres(rs.getString("nombres"));
                    cliente.setApellidos(rs.getString("apellidos"));
                    cliente.setCorreo(rs.getString("correo"));
                    cliente.setTelefono(rs.getString("telefono"));
                    cliente.setDireccion(rs.getString("direccion"));
                    cliente.setEstado(rs.getString("estado"));
                    cliente.setRegistradoPor(rs.getLong("creado_por"));
                    cliente.setNombreCiudad(rs.getString("nombre_ciudad"));
                    cliente.setDepartamento(rs.getString("departamento"));
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al consultar cliente: " + e.getMessage());
        }

        return cliente;
    }

    // ACTUALIZAR CLIENTE
    public int actualizar(clienteVo cliente) {

        String sql = "UPDATE clientes SET "
                + "id_ciudad = ?, "
                + "tipo_documento = ?, "
                + "numero_documento = ?, "
                + "nombres = ?, "
                + "apellidos = ?, "
                + "correo = ?, "
                + "telefono = ?, "
                + "direccion = ?, "
                + "estado = ? "
                + "WHERE id_cliente = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (cliente.getIdCiudad() > 0) {
                ps.setInt(1, cliente.getIdCiudad());
            } else {
                ps.setNull(1, java.sql.Types.INTEGER);
            }

            ps.setString(2, cliente.getTipoDocumento());
            ps.setString(3, cliente.getNumeroDocumento());
            ps.setString(4, cliente.getNombres());
            ps.setString(5, cliente.getApellidos());
            ps.setString(6, cliente.getCorreo());
            ps.setString(7, cliente.getTelefono());
            ps.setString(8, cliente.getDireccion());
            ps.setString(9, cliente.getEstado());
            ps.setLong(10, cliente.getIdCliente());

            return ps.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Error al actualizar cliente: " + e.getMessage());
            return 0;
        }
    }

    // CAMBIAR ESTADO DEL CLIENTE
    public int estado(long idCliente, String estado) {

        if (!"ACTIVO".equals(estado) && !"INACTIVO".equals(estado)) {
            return 0;
        }

        String sql = "UPDATE clientes SET estado = ? "
                + "WHERE id_cliente = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setLong(2, idCliente);

            return ps.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Error al cambiar estado del cliente: "
                    + e.getMessage());
            return 0;
        }
    }

    // BAJA LÓGICA DEL CLIENTE
    public int eliminar(long idCliente) {
        return estado(idCliente, "INACTIVO");
    }

    // LISTAR CIUDADES
    public List<ciudadVo> listarCiudades() {

        List<ciudadVo> lista = new ArrayList<>();

        String sql = "SELECT id_ciudad, nombre, departamento "
                + "FROM ciudades "
                + "ORDER BY departamento, nombre";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                ciudadVo ciudad = new ciudadVo();

                ciudad.setIdCiudad(rs.getInt("id_ciudad"));
                ciudad.setNombre(rs.getString("nombre"));
                ciudad.setDepartamento(rs.getString("departamento"));

                lista.add(ciudad);
            }

        } catch (SQLException e) {
            System.out.println("Error al listar ciudades: " + e.getMessage());
        }

        return lista;
    }

    // LISTAR SOLAMENTE CLIENTES ACTIVOS
    public List<clienteVo> listarActivos() {

        List<clienteVo> lista = new ArrayList<>();

        String sql = "SELECT c.*, ci.nombre AS nombre_ciudad, "
                + "ci.departamento "
                + "FROM clientes c "
                + "LEFT JOIN ciudades ci ON c.id_ciudad = ci.id_ciudad "
                + "WHERE c.estado = 'ACTIVO' "
                + "ORDER BY c.nombres ASC, c.apellidos ASC";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                clienteVo cliente = new clienteVo();

                cliente.setIdCliente(rs.getLong("id_cliente"));
                cliente.setIdCiudad(rs.getInt("id_ciudad"));
                cliente.setTipoDocumento(rs.getString("tipo_documento"));
                cliente.setNumeroDocumento(rs.getString("numero_documento"));
                cliente.setNombres(rs.getString("nombres"));
                cliente.setApellidos(rs.getString("apellidos"));
                cliente.setCorreo(rs.getString("correo"));
                cliente.setTelefono(rs.getString("telefono"));
                cliente.setDireccion(rs.getString("direccion"));
                cliente.setEstado(rs.getString("estado"));
                cliente.setRegistradoPor(rs.getLong("creado_por"));
                cliente.setNombreCiudad(rs.getString("nombre_ciudad"));
                cliente.setDepartamento(rs.getString("departamento"));

                lista.add(cliente);
            }

        } catch (SQLException e) {
            System.out.println("Error al listar clientes activos: " + e.getMessage());
        }

        return lista;
    }

    // CONTAR CLIENTES REGISTRADOS POR EL ASESOR
    public int contarClientesPorAsesor(long idAsesor) {

        String sql = "SELECT COUNT(*) AS total "
                + "FROM clientes "
                + "WHERE creado_por = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, idAsesor);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getInt("total");
                }
            }

        } catch (SQLException e) {

            System.out.println(
                    "Error al contar clientes del asesor: "
                    + e.getMessage());
        }

        return 0;
    }
}