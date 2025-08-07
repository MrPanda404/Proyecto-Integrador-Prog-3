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
    public class DaoArticulo
    {
        AccesoDatos ds = new AccesoDatos();

        public Articulo getArticulo(Articulo art)
        {
            string consulta = "SELECT * FROM Articulos WHERE ID_Articulo='" + art.CodArticulo + "'";
            DataTable tabla = ds.ObtenerTabla("Articulos", consulta);

            art.CodArticulo = tabla.Rows[0][0].ToString();
            art.IdVendedor = tabla.Rows[0][1].ToString();
            art.Nombre = tabla.Rows[0][2].ToString();
            art.Descripcion = tabla.Rows[0][3].ToString();
            art.Precio = Convert.ToDecimal(tabla.Rows[0][4].ToString());
            art.Stock = Convert.ToInt32(tabla.Rows[0][6].ToString());
            art.ImagenUrl = tabla.Rows[0][7].ToString();
            art.Estado = Convert.ToBoolean(tabla.Rows[0][8].ToString());

            // CATEGORIA:
            DaoCategoria dc = new DaoCategoria();
            Categoria cat = new Categoria();
            cat.IdCategoria = tabla.Rows[0][5].ToString();

            art.Categoria = dc.getCategoria(cat);

            return art;
        }

        public DataTable getTablaArticulos(string nombre = null, string idCategoria = null, bool activo = true, decimal minPrecio = -1, decimal maxPrecio = -1, int minStock = -1, int maxStock = -1)
        {
            
            string consulta = "SELECT [ID_Articulo] as ID ,[ID_Vendedor_Articulo] as IdVendedor, Usuarios.NOMBRE as Vendedor,[Nombre_Articulo] as Nombre ,[Descripcion_Articulo] as Descripción ,[Precio_Articulo] as Precio ,[ID_Categoria_Articulo] as [ID Categoría]  ,Categorias.Nombre as [Categoria],[Stock_Articulo] as Stock, [ImagenURL], Estado_Articulo FROM [TPINTEGRADOR].[dbo].[Articulos] INNER JOIN Categorias ON Articulos.ID_Categoria_Articulo = Categorias.ID_Categoria"
                 + " INNER JOIN Usuarios ON Usuarios.ID_Usuario = Articulos.ID_Vendedor_Articulo";
            consulta += " WHERE Estado_Articulo='" + (activo ? 1 : 0) + "'";
            if (nombre != null) consulta += " AND Nombre_Articulo LIKE '%" + nombre + "%'";
            if (idCategoria != null) consulta += " AND ID_Categoria_Articulo='" + idCategoria + "'";

            if (minPrecio > -1)
                consulta += " AND Precio_Articulo >='" + minPrecio + "'";
            if (maxPrecio > -1)
                consulta += " AND Precio_Articulo <='" + maxPrecio + "'";

            if (minStock > -1)
                consulta += " AND Stock_Articulo >='" + minStock + "'";
            if (maxStock > -1)
                consulta += " AND Stock_Articulo <='" + maxStock + "'";
                   
            DataTable tabla = ds.ObtenerTabla("Articulos", consulta);
            return tabla;
        }

        public Boolean existeArticulo(Articulo art)
        {
            String consulta = "SELECT ID_Articulo FROM Articulos WHERE ID_Articulo='" + art.CodArticulo + "'";
            return ds.existe(consulta);
        }

        public bool ingresoArticuloRepetido(Articulo art)
        {
            string consulta = "SELECT ID_Articulo FROM Articulos WHERE "
                + "Nombre_Articulo='" + art.Nombre + "' " 
                + "AND ID_Vendedor_Articulo='" + art.IdVendedor + "'";
            return ds.existe(consulta);
        }

        // BAJA ART
        public int bajaArticulo(Articulo art)
        {
            SqlCommand comando = new SqlCommand();
            ArmarParametrosArticuloBaja(ref comando, art);
            return ds.EjecutarProcedimientoAlmacenado(comando, "spBajaArticulo");
        }

        private void ArmarParametrosArticuloBaja(ref SqlCommand Comando, Articulo art)
        {
            SqlParameter SqlParametros = new SqlParameter();
            SqlParametros = Comando.Parameters.Add("@id_art", SqlDbType.Char);
            SqlParametros.Value = art.CodArticulo;
        }
        // END BAJA

        // AGREGAR ART
        public int AgregarArticulo(Articulo art)
        {
            SqlCommand comando = new SqlCommand();
            ArmarParametrosArticuloAgregar(ref comando, art);
            return ds.EjecutarProcedimientoAlmacenado(comando, "spAgregarArticulo");
        }

        private void ArmarParametrosArticuloAgregar(ref SqlCommand comando, Articulo art)
        {
            SqlParameter parametros = new SqlParameter();
            parametros = comando.Parameters.Add("@id_vend", SqlDbType.Char);
            parametros.Value = art.IdVendedor;
            parametros = comando.Parameters.Add("@nombre", SqlDbType.NVarChar);
            parametros.Value = art.Nombre;
            parametros = comando.Parameters.Add("@desc", SqlDbType.NVarChar);
            parametros.Value = art.Descripcion;
            parametros = comando.Parameters.Add("@precio", SqlDbType.Decimal);
            parametros.Value = art.Precio;
            parametros = comando.Parameters.Add("@categ", SqlDbType.Char);
            parametros.Value = art.Categoria.IdCategoria;
            parametros = comando.Parameters.Add("@stock", SqlDbType.Int);
            parametros.Value = art.Stock;
            parametros = comando.Parameters.Add("@imagenurl", SqlDbType.NVarChar);
            parametros.Value = art.ImagenUrl;
        }
        // END AGREGAR

        // MODIFICAR
        public int modificarArticulo(Articulo art)
        {
            SqlCommand comando = new SqlCommand();
            ArmarParametrosArticuloModificar(ref comando, art);
            return ds.EjecutarProcedimientoAlmacenado(comando, "spModificarArticulo");
        }

        private void ArmarParametrosArticuloModificar(ref SqlCommand Comando, Articulo art)
        {
            SqlParameter SqlParametros = new SqlParameter();
            SqlParametros = Comando.Parameters.Add("@id_art", SqlDbType.Char);
            SqlParametros.Value = art.CodArticulo;

            SqlParametros = Comando.Parameters.Add("@nombre", SqlDbType.NVarChar);
            SqlParametros.Value = art.Nombre;

            SqlParametros = Comando.Parameters.Add("@desc", SqlDbType.NVarChar);
            SqlParametros.Value = art.Descripcion;

            SqlParametros = Comando.Parameters.Add("@precio", SqlDbType.Decimal);
            SqlParametros.Value = art.Precio;

            SqlParametros = Comando.Parameters.Add("@categ", SqlDbType.Char);
            SqlParametros.Value = art.Categoria.IdCategoria;

            SqlParametros = Comando.Parameters.Add("@stock", SqlDbType.Int);
            SqlParametros.Value = art.Stock;

            SqlParametros = Comando.Parameters.Add("@estado", SqlDbType.Bit);
            SqlParametros.Value = art.Estado;
        }

        public DataTable getTablaArticulosUsuario(string idusuario, string nombre = null, string idCategoria = null, decimal minPrecio = -1, decimal maxPrecio = -1, int minStock = -1, int maxStock = -1)
        {
            string consulta = "SELECT [ID_Articulo] as ID ,[ID_Vendedor_Articulo] as Vendedor ,[Nombre_Articulo] as Nombre ,[Descripcion_Articulo] as Descripción ,[Precio_Articulo] as Precio ,[ID_Categoria_Articulo] as [ID Categoría]  ,Categorias.Nombre as [Categoria],[Stock_Articulo] as Stock, [ImagenURL], Estado_Articulo FROM [TPINTEGRADOR].[dbo].[Articulos] INNER JOIN Categorias ON Articulos.ID_Categoria_Articulo = Categorias.ID_Categoria";
            consulta += " WHERE ID_Vendedor_Articulo='" + idusuario + "'";

            if (nombre != null) consulta += " AND Nombre_Articulo LIKE '%" + nombre + "%'";
            if (idCategoria != null) consulta += " AND ID_Categoria_Articulo='" + idCategoria + "'";

            if (minPrecio > -1)
                consulta += " AND Precio_Articulo >='" + minPrecio + "'";
            if (maxPrecio > -1)
                consulta += " AND Precio_Articulo >='" + maxPrecio + "'";

            if (minStock > -1)
                consulta += " AND Stock_Articulo >='" + minStock + "'";
            if (maxStock > -1)
                consulta += " AND Stock_Articulo <='" + maxStock + "'";

            DataTable tabla = ds.ObtenerTabla("Articulos", consulta);
            return tabla;
        }

        public DataTable getTablaArticulosVendedor(string idVendedor, string nombre = null)
        {
            string consulta = "SELECT [ID_Articulo] as ID ,[ID_Vendedor_Articulo] as Vendedor ,[Nombre_Articulo] as Nombre ,[Descripcion_Articulo] as Descripción ,[Precio_Articulo] as Precio ,[ID_Categoria_Articulo] as [ID Categoría]  ,Categorias.Nombre as [Categoria],[Stock_Articulo] as Stock, [ImagenURL], Estado_Articulo FROM [TPINTEGRADOR].[dbo].[Articulos] INNER JOIN Categorias ON Articulos.ID_Categoria_Articulo = Categorias.ID_Categoria";
            consulta += " WHERE ID_Vendedor_Articulo='" + idVendedor + "' AND Estado_Articulo=1";

            if (nombre != null) 
                consulta += " AND Nombre_Articulo LIKE '%" + nombre + "%'";

            DataTable tabla = ds.ObtenerTabla("Articulos", consulta);
            return tabla;
        }

        public DataTable getTablaArticulosCategoria(string idcategoria, string idarticulo)
        {
            string consulta = "SELECT ID_Articulo,Nombre_Articulo, ImagenURL FROM [TPINTEGRADOR].[dbo].[Articulos] INNER JOIN Categorias ON Articulos.ID_Categoria_Articulo = Categorias.ID_Categoria";
            consulta += " WHERE ID_Categoria='" + idcategoria + "' AND NOT ID_Articulo ='" + idarticulo + "'" ;

            DataTable tabla = ds.ObtenerTabla("Articulos", consulta);
            return tabla;
        }
        public DataTable getArticulosConPocoStock(string idusuario)
        {
            string consulta = "SELECT ID_Articulo, Nombre_Articulo, Stock_Articulo FROM Articulos " +
                     "WHERE Stock_Articulo <= 5 AND ID_Vendedor_Articulo = '" + idusuario + "'";
            DataTable tabla = ds.ObtenerTabla("Articulos", consulta);
            return tabla;
        }
    }
}