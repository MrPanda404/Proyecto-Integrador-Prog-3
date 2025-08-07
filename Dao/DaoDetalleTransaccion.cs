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
    public class DaoDetalleTransaccion
    {
        AccesoDatos ds = new AccesoDatos();
        public DetalleTransaccion getDT(DetalleTransaccion dtran)
        {
            string consulta = "SELECT * FROM Detalle_Transacciones WHERE ID_Transaccion_DT='" + dtran.IdTransaccion + "' AND ID_Articulo_DT='" + dtran.Articulo.CodArticulo + "'";
            DataTable tabla = ds.ObtenerTabla("Detalle_Transacciones", consulta);
            dtran.IdTransaccion = Convert.ToInt32(tabla.Rows[0][0]);
            Articulo art = new Articulo();
            art.CodArticulo= tabla.Rows[0][1].ToString();
            dtran.Articulo = art;
            dtran.PrecioUnitario = Convert.ToDecimal(tabla.Rows[0][2]);
            dtran.Cantidad = Convert.ToInt32(tabla.Rows[0][3]);
            return dtran;
        }
        public int agregarDT(DetalleTransaccion dtran)
        {
            SqlCommand comando = new SqlCommand();
            ArmarParametrosAgregarDT(ref comando, dtran);
            return ds.EjecutarProcedimientoAlmacenado(comando, "spAgregarDetalleTransacciones");
        }
        private void ArmarParametrosAgregarDT(ref SqlCommand Comando, DetalleTransaccion dtran)
        {
            SqlParameter SqlParametros = new SqlParameter();
            SqlParametros = Comando.Parameters.Add("@idTransaccion", SqlDbType.Int);
            SqlParametros.Value = dtran.IdTransaccion;
            SqlParametros = Comando.Parameters.Add("@idArticulo", SqlDbType.Char);
            SqlParametros.Value = dtran.Articulo.CodArticulo;
            SqlParametros = Comando.Parameters.Add("@PrecioUnitario", SqlDbType.Decimal);
            SqlParametros.Value = dtran.PrecioUnitario;
            SqlParametros = Comando.Parameters.Add("@cant", SqlDbType.Int);
            SqlParametros.Value = dtran.Cantidad;
        }

        public DataTable obtenerDetallesVenta(int idTransaccion, string idVendedor)
        {
            string consulta = "SELECT [ID_Transaccion_DT] , Articulos.ID_Articulo, Articulos.Nombre_Articulo" +
                ",Articulos.ImagenURL ,[Cantidad] ,[PU]" +
                " FROM[Detalle_Transacciones]" +
                "INNER JOIN Articulos ON Articulos.ID_Articulo = Detalle_Transacciones.ID_Articulo_DT " +
                "WHERE ID_Transaccion_DT ='" + idTransaccion + "' AND " +
                "ID_Articulo_DT IN (SELECT ID_Articulo FROM Articulos WHERE ID_Vendedor_Articulo='" + idVendedor + "')";

            return ds.ObtenerTabla("Transacciones", consulta);
        }

        public DataTable obtenerDetallesCompra(int idTransaccion)
        {
            string consulta = "SELECT ID_Transaccion_DT, Articulos.ID_Articulo, Articulos.Nombre_Articulo, "
            + " Articulos.ImagenURL, Usuarios.NOMBRE as Vendedor, Cantidad, PU FROM Detalle_Transacciones"
            + " INNER JOIN Articulos ON Detalle_Transacciones.ID_Articulo_DT = Articulos.ID_Articulo"
            + " INNER JOIN Usuarios ON Articulos.ID_Vendedor_Articulo = Usuarios.ID_USUARIO"
            + " WHERE Id_Transaccion_DT='" + idTransaccion + "'";

            return ds.ObtenerTabla("Detalle_Transacciones", consulta);
        }
    }
}

/*
CREATE PROCEDURE spAgregarDetalleTransacciones
    (@idTransaccion int, @idArticulo char(5), @cant int, @precioUnitario decimal(8, 2))
AS
    INSERT INTO Detalle_Transacciones (ID_Transaccion_DT, ID_Articulo_DT, Cantidad, PU)
    VALUES(@idTransaccion, @idArticulo, @cant, @precioUnitario)
GO
*/
