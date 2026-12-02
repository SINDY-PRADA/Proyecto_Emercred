package model;

import java.math.BigDecimal;

public class productoFinancieroVo {

    private long idProducto;
    private long idEntidad;
    private String nombre;
    private String descripcion;
    private BigDecimal montoMinimo;
    private BigDecimal montoMaximo;
    private int plazoMinimoMeses;
    private int plazoMaximoMeses;
    private String estado;

    // CONSTRUCTOR VACÍO
    public productoFinancieroVo() {
    }

    // GETTERS Y SETTERS

    public long getIdProducto() {
        return idProducto;
    }

    public void setIdProducto(long idProducto) {
        this.idProducto = idProducto;
    }

    public long getIdEntidad() {
        return idEntidad;
    }

    public void setIdEntidad(long idEntidad) {
        this.idEntidad = idEntidad;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public BigDecimal getMontoMinimo() {
        return montoMinimo;
    }

    public void setMontoMinimo(BigDecimal montoMinimo) {
        this.montoMinimo = montoMinimo;
    }

    public BigDecimal getMontoMaximo() {
        return montoMaximo;
    }

    public void setMontoMaximo(BigDecimal montoMaximo) {
        this.montoMaximo = montoMaximo;
    }

    public int getPlazoMinimoMeses() {
        return plazoMinimoMeses;
    }

    public void setPlazoMinimoMeses(int plazoMinimoMeses) {
        this.plazoMinimoMeses = plazoMinimoMeses;
    }

    public int getPlazoMaximoMeses() {
        return plazoMaximoMeses;
    }

    public void setPlazoMaximoMeses(int plazoMaximoMeses) {
        this.plazoMaximoMeses = plazoMaximoMeses;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }
}