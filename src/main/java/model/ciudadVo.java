package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ciudadVo {

    private int idCiudad;
    private String nombre;
    private String departamento;

    public int getIdCiudad() {
        return idCiudad;
    }

    public void setIdCiudad(int idCiudad) {
        this.idCiudad = idCiudad;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDepartamento() {
        return departamento;
    }

    public void setDepartamento(String departamento) {
        this.departamento = departamento;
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
}
