using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Entidades;
using Dao;
using System.Data;

namespace Negocio
{
    public class NegocioTransaccion
    {
        DaoTransacción dao = new DaoTransacción();
        public Transaccion getTransaccion(int idTransaccion)
        {
            Transaccion transaccion = new Transaccion();
            transaccion.IdTransaccion = idTransaccion;
            transaccion = dao.getTransaccion(transaccion);
            return transaccion;
        }

        public int agregarTransaccion(Transaccion tr)
        {
            int codigoTransaccion = dao.agregarTransaccion(tr);
            return codigoTransaccion;
        }

        public DataTable getTablaporUsuario(string idusuario, DateTime fechaInicio, DateTime fechaFin, decimal minTotal = -1, decimal maxTotal = -1)
        {
            return dao.getTablaTransaccionUsuario(idusuario, fechaInicio, fechaFin, minTotal, maxTotal);
        }

        public DataTable getVentas(string idVendedor, DateTime fechaInicio, DateTime fechaFin, decimal minTotal = -1, decimal maxTotal = -1)
        {
            return dao.getVentas(idVendedor, fechaInicio, fechaFin, minTotal, maxTotal);
        }
        public DataTable cargarDdlAnios()
        {
            return dao.getAniosConTransacciones();
        }

        public DataTable cargarChart(int anio, string comprador)
        {
            return dao.getVentasPorMes(anio, comprador);
        }

        public DataTable AniosConVentas(string idVendedor)
        {
            return dao.AniosConVentas(idVendedor);
        }
        public DataTable MesesConVentas(string idVendedor, int anio)
        {
            return dao.MesesConVentas(idVendedor, anio);
        }
        public DataTable EstadisticasVentasPorMes(string idVendedor, int anio, int mes)
        {
            return dao.EstadisticasVentasMes(idVendedor, anio, mes);
        }
    }
}
