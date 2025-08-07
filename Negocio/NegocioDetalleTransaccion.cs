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
    public class NegocioDetalleTransaccion
    {
        DaoDetalleTransaccion dao = new DaoDetalleTransaccion();

        public int agregarDT(DetalleTransaccion dtr)
        {
           return dao.agregarDT(dtr);
        }

        public DataTable getDetalleVenta(int nroTransaccion, string idVendedor)
        {
            return dao.obtenerDetallesVenta(nroTransaccion, idVendedor);
        }

        public DataTable getDetallesCompra(int nroTransaccion)
        {
            return dao.obtenerDetallesCompra(nroTransaccion);
        }
    }
}
