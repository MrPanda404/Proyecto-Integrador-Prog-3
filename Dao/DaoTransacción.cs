using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Entidades;

namespace Dao
{
    public class DaoTransacción
    {
        AccesoDatos ds = new AccesoDatos();
        public Transaccion getTransaccion(Transaccion transaccion)
        {
            string consulta = "SELECT * FROM Transacciones WHERE ID_Transaccion='" + transaccion.IdTransaccion + "'";
            DataTable tabla = ds.ObtenerTabla("Transacciones", consulta);
            transaccion.IdTransaccion = Convert.ToInt32(tabla.Rows[0][0]);
            transaccion.IdComprador = tabla.Rows[0][1].ToString();
            transaccion.Total = Convert.ToDecimal(tabla.Rows[0][2]);
            transaccion.Fecha = Convert.ToDateTime(tabla.Rows[0][3]);
            return transaccion;
        }
        
        public int agregarTransaccion(Transaccion transaccion)
        {
            SqlCommand comando = new SqlCommand();
            ArmarParametrosAgregarTransaccion(ref comando, transaccion);
            return ds.recuperarIdTransaccion(comando, "spAgregarTrDevuelveId");
        }
        private void ArmarParametrosAgregarTransaccion(ref SqlCommand Comando, Transaccion transaccion)
        {
            SqlParameter SqlParametros = new SqlParameter();
            SqlParametros = Comando.Parameters.Add("@IDCOMPRADOR", SqlDbType.Char);
            SqlParametros.Value = transaccion.IdComprador;
            SqlParametros = Comando.Parameters.Add("@TOTAL", SqlDbType.Decimal);
            SqlParametros.Value = transaccion.Total;
        }

        public DataTable getTablaTransaccionUsuario(string idusuario, DateTime fechaInicio, DateTime fechaFin, decimal minTotal = -1, decimal maxTotal = -1)
        {
            string consulta = "SELECT ID_Transaccion, Total , Fecha FROM Transacciones "
                + "WHERE ID_Comprador='" + idusuario + "'";

            if (minTotal > -1)
            {
                consulta += " AND Total >='" + minTotal + "'";
            }
            if (maxTotal > -1)
            {
                consulta += " AND Total <='" + maxTotal + "'";
            }
            if (fechaInicio != DateTime.MinValue)
            {
                consulta += " AND Fecha >= '" + fechaInicio.ToString("yyyy-MM-dd") + "'";
            }
            if (fechaFin != DateTime.MinValue)
            {
                consulta += " AND Fecha <= '" + fechaFin.ToString("yyyy-MM-dd") + "'";
            }

            DataTable tabla = ds.ObtenerTabla("Transacciones", consulta);
            return tabla;
        }

        public DataTable getVentas(string idVendedor, DateTime fechaInicio, DateTime fechaFin, decimal minTotal = -1, decimal maxTotal = -1)
        {
            string consulta = "SELECT ID_Transaccion as [Nro Transaccion], Usuarios.NOMBRE as [Comprador], Fecha, DT_Vendedor.[Cantidad Vendida], DT_Vendedor.Total FROM Transacciones INNER JOIN "
                + "(SELECT ID_Transaccion_DT, SUM(Cantidad) as [Cantidad Vendida], SUM((Cantidad * PU)) as Total FROM Detalle_Transacciones "
                + "WHERE ID_Articulo_DT IN(SELECT ID_Articulo FROM Articulos WHERE ID_Vendedor_Articulo='" + idVendedor + "') "
                + "GROUP BY ID_Transaccion_DT) as DT_Vendedor "
                + "ON Transacciones.ID_Transaccion = DT_Vendedor.ID_Transaccion_DT "
                + "INNER JOIN Usuarios ON Usuarios.ID_USUARIO = Transacciones.ID_Comprador";

            consulta += armarFiltrosVendedor(fechaInicio, fechaFin, minTotal, maxTotal);
            consulta += " ORDER BY Fecha DESC";

            return ds.ObtenerTabla("Transacciones", consulta);
        }

        public DataTable AniosConVentas(string idVendedor)
        {
            string consulta = "SELECT DISTINCT YEAR(Fecha) as Anio FROM Transacciones INNER JOIN "
                + "(SELECT ID_Transaccion_DT FROM Detalle_Transacciones "
                + "WHERE ID_Articulo_DT IN(SELECT ID_Articulo FROM Articulos WHERE ID_Vendedor_Articulo='" + idVendedor + "') "
                + "GROUP BY ID_Transaccion_DT) as DT_Vendedor "
                + "ON Transacciones.ID_Transaccion = DT_Vendedor.ID_Transaccion_DT "
                + "ORDER BY Anio DESC";

            return ds.ObtenerTabla("Transacciones", consulta);
        }

        public DataTable MesesConVentas(string idVendedor, int year)
        {
            string consulta = "SELECT DISTINCT MONTH(Fecha) as nroMes, DATENAME(month, Fecha) as Mes FROM Transacciones INNER JOIN "
                + "(SELECT ID_Transaccion_DT FROM Detalle_Transacciones "
                + "WHERE ID_Articulo_DT IN(SELECT ID_Articulo FROM Articulos WHERE ID_Vendedor_Articulo='" + idVendedor + "') "
                + "GROUP BY ID_Transaccion_DT) as DT_Vendedor "
                + "ON Transacciones.ID_Transaccion = DT_Vendedor.ID_Transaccion_DT "
                + "WHERE YEAR(Fecha) = '" + year + "'";

            return ds.ObtenerTabla("Transacciones", consulta);
        }

        public DataTable EstadisticasVentasMes(string idVendedor, int year, int mes)
        {
            string consulta = "SELECT SUM(DT_Vendedor.[Cantidad Vendida]) AS [Articulos Vendidos], SUM(DT_Vendedor.Total) AS [Total Recaudado]  FROM Transacciones INNER JOIN "
                + "(SELECT ID_Transaccion_DT, SUM(Cantidad) AS [Cantidad Vendida], SUM(Cantidad * PU) AS Total FROM Detalle_Transacciones "
                + "WHERE ID_Articulo_DT IN(SELECT ID_Articulo FROM Articulos WHERE ID_Vendedor_Articulo='" + idVendedor + "') "
                + "GROUP BY ID_Transaccion_DT) AS DT_Vendedor "
                + "ON Transacciones.ID_Transaccion = DT_Vendedor.ID_Transaccion_DT "
                + "WHERE YEAR(Fecha) = '" + year + "'";
                
            if (mes > 0)
                consulta += " AND MONTH(Fecha) ='" + mes + "'";

            return ds.ObtenerTabla("Transacciones", consulta);
        }

        private string armarFiltrosVendedor(DateTime fechaInicio, DateTime fechaFin, decimal minTotal = -1, decimal maxTotal = -1)
        {
            string filtros = "";
            if (minTotal > -1)
            {
                filtros += getWhereOrAnd(filtros) + "DT_Vendedor.Total >='" + minTotal + "'";
            }
            if (maxTotal > -1)
            {
                filtros += getWhereOrAnd(filtros) + "DT_Vendedor.Total <='" + maxTotal + "'";
            }
            if (fechaInicio != DateTime.MinValue)
            {
                filtros += getWhereOrAnd(filtros) + "Fecha >='" + fechaInicio.ToString("yyyy-MM-dd") + "'";
            }
            if (fechaFin != DateTime.MinValue)
            {
                filtros += getWhereOrAnd(filtros) + "Fecha <='" + fechaFin.ToString("yyyy-MM-dd") + "'";
            }
            return filtros;
        }

        private string getWhereOrAnd(string consulta)
        {
            if (consulta.Contains("WHERE"))
                return " AND ";
            else
                return " WHERE ";
        }

        public DataTable getAniosConTransacciones()
        {
            string consulta = "SELECT DISTINCT YEAR(Fecha) AS Anio FROM Transacciones";
            return ds.ObtenerTabla("Transacciones", consulta);
        }

        public DataTable getVentasPorMes(int anio, string comprador)
        {
            string consulta = "SELECT MONTH(Fecha) AS Mes, COUNT(*) AS CantidadCompras "
                            + "FROM Transacciones "
                            + "WHERE YEAR(Fecha) = @anio "
                            + "AND ID_Comprador = @comprador "
                            + "GROUP BY MONTH(Fecha) ";
            return ds.ObtenerVentasPorMesDeUsuario(anio, comprador, consulta);
        }

    }
}
