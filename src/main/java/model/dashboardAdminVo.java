
package model;

public class dashboardAdminVo {

    private int pendientes;
    private int enRevision;
    private int aprobadas;
    private int rechazadas;
    private int totalSolicitudes;

    public int getPendientes() {
        return pendientes;
    }

    public void setPendientes(int pendientes) {
        this.pendientes = pendientes;
    }

    public int getEnRevision() {
        return enRevision;
    }

    public void setEnRevision(int enRevision) {
        this.enRevision = enRevision;
    }

    public int getAprobadas() {
        return aprobadas;
    }

    public void setAprobadas(int aprobadas) {
        this.aprobadas = aprobadas;
    }

    public int getRechazadas() {
        return rechazadas;
    }

    public void setRechazadas(int rechazadas) {
        this.rechazadas = rechazadas;
    }

    public int getTotalSolicitudes() {
        return totalSolicitudes;
    }

    public void setTotalSolicitudes(int totalSolicitudes) {
        this.totalSolicitudes = totalSolicitudes;
    }
}