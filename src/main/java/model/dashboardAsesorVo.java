
package model;

import java.util.ArrayList;
import java.util.List;

public class dashboardAsesorVo {

    private int clientesRegistrados;
    private int solicitudesRegistradas;
    private int solicitudesEnProceso;
    private int solicitudesAprobadas;

    // NUEVOS INDICADORES POR ESTADO
    private int solicitudesPendientes;
    private int solicitudesEnRevision;
    private int solicitudesRechazadas;

    // ACTIVIDAD RECIENTE
    private List<historialSolicitudDetalleVo> actividadReciente =
            new ArrayList<>();

    public int getClientesRegistrados() {
        return clientesRegistrados;
    }

    public void setClientesRegistrados(int clientesRegistrados) {
        this.clientesRegistrados = clientesRegistrados;
    }

    public int getSolicitudesRegistradas() {
        return solicitudesRegistradas;
    }

    public void setSolicitudesRegistradas(int solicitudesRegistradas) {
        this.solicitudesRegistradas = solicitudesRegistradas;
    }

    public int getSolicitudesEnProceso() {
        return solicitudesEnProceso;
    }

    public void setSolicitudesEnProceso(int solicitudesEnProceso) {
        this.solicitudesEnProceso = solicitudesEnProceso;
    }

    public int getSolicitudesAprobadas() {
        return solicitudesAprobadas;
    }

    public void setSolicitudesAprobadas(int solicitudesAprobadas) {
        this.solicitudesAprobadas = solicitudesAprobadas;
    }

    // PENDIENTES
    public int getSolicitudesPendientes() {
        return solicitudesPendientes;
    }

    public void setSolicitudesPendientes(int solicitudesPendientes) {
        this.solicitudesPendientes = solicitudesPendientes;
    }

    // EN REVISION
    public int getSolicitudesEnRevision() {
        return solicitudesEnRevision;
    }

    public void setSolicitudesEnRevision(int solicitudesEnRevision) {
        this.solicitudesEnRevision = solicitudesEnRevision;
    }

    // RECHAZADAS
    public int getSolicitudesRechazadas() {
        return solicitudesRechazadas;
    }

    public void setSolicitudesRechazadas(int solicitudesRechazadas) {
        this.solicitudesRechazadas = solicitudesRechazadas;
    }

    // ACTIVIDAD RECIENTE
    public List<historialSolicitudDetalleVo> getActividadReciente() {
        return actividadReciente;
    }

    public void setActividadReciente(
            List<historialSolicitudDetalleVo> actividadReciente) {
        this.actividadReciente = actividadReciente;
    }
}