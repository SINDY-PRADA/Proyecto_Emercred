package model;

import java.sql.Timestamp;

public class asignacionSolicitudVo {

    private long idAsignacion;
    private long idSolicitud;
    private long idAnalista;
    private long asignadoPor;
    private Timestamp asignadoEn;
    private Timestamp finalizadoEn;
    private String observacion;

    public asignacionSolicitudVo() {
    }

    public long getIdAsignacion() {
        return idAsignacion;
    }

    public void setIdAsignacion(long idAsignacion) {
        this.idAsignacion = idAsignacion;
    }

    public long getIdSolicitud() {
        return idSolicitud;
    }

    public void setIdSolicitud(long idSolicitud) {
        this.idSolicitud = idSolicitud;
    }

    public long getIdAnalista() {
        return idAnalista;
    }

    public void setIdAnalista(long idAnalista) {
        this.idAnalista = idAnalista;
    }

    public long getAsignadoPor() {
        return asignadoPor;
    }

    public void setAsignadoPor(long asignadoPor) {
        this.asignadoPor = asignadoPor;
    }

    public Timestamp getAsignadoEn() {
        return asignadoEn;
    }

    public void setAsignadoEn(Timestamp asignadoEn) {
        this.asignadoEn = asignadoEn;
    }

    public Timestamp getFinalizadoEn() {
        return finalizadoEn;
    }

    public void setFinalizadoEn(Timestamp finalizadoEn) {
        this.finalizadoEn = finalizadoEn;
    }

    public String getObservacion() {
        return observacion;
    }

    public void setObservacion(String observacion) {
        this.observacion = observacion;
    }
}