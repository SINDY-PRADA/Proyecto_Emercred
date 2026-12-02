package model;

import java.sql.Timestamp;

public class historialSolicitudVo {

    private long idHistorial;
    private long idSolicitud;
    private long idUsuario;
    private long idEstadoAnterior;
    private long idEstadoNuevo;
    private String comentario;
    private Timestamp fechaCambio;

    public historialSolicitudVo() {
    }

    public long getIdHistorial() {
        return idHistorial;
    }

    public void setIdHistorial(long idHistorial) {
        this.idHistorial = idHistorial;
    }

    public long getIdSolicitud() {
        return idSolicitud;
    }

    public void setIdSolicitud(long idSolicitud) {
        this.idSolicitud = idSolicitud;
    }

    public long getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(long idUsuario) {
        this.idUsuario = idUsuario;
    }

    public long getIdEstadoAnterior() {
        return idEstadoAnterior;
    }

    public void setIdEstadoAnterior(long idEstadoAnterior) {
        this.idEstadoAnterior = idEstadoAnterior;
    }

    public long getIdEstadoNuevo() {
        return idEstadoNuevo;
    }

    public void setIdEstadoNuevo(long idEstadoNuevo) {
        this.idEstadoNuevo = idEstadoNuevo;
    }

    public String getComentario() {
        return comentario;
    }

    public void setComentario(String comentario) {
        this.comentario = comentario;
    }

    public Timestamp getFechaCambio() {
        return fechaCambio;
    }

    public void setFechaCambio(Timestamp fechaCambio) {
        this.fechaCambio = fechaCambio;
    }
}