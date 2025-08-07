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
    public class DaoCategoria
    {
        AccesoDatos ds = new AccesoDatos();

        public Categoria getCategoria(Categoria cat)
        {
            string consulta = "SELECT * FROM Categorias WHERE ID_Categoria='" + cat.IdCategoria + "'";
            DataTable tabla = ds.ObtenerTabla("Categorias", consulta);
            cat.IdCategoria = tabla.Rows[0][0].ToString();
            cat.NombreCategoria = tabla.Rows[0][1].ToString();
            cat.Descripcion = tabla.Rows[0][2].ToString();

            return cat;
        }

        public DataTable getTablaCategorias(string name = null, bool activo = true)
        {
            string consulta = "SELECT * FROM [Categorias]";
            consulta += " WHERE ACTIVO='" + (activo ? 1 : 0) +"'";
            if (name != null)
                consulta += " AND Nombre LIKE '%" + name + "%'";
                consulta += " ORDER BY Nombre ASC";

            DataTable tabla = ds.ObtenerTabla("Categorias", consulta);
            return tabla;
        }

        public Boolean existeCategoria(Categoria cat)
        {
            String consulta = "SELECT Nombre FROM Categorias WHERE Nombre='" + cat.NombreCategoria + "'";
            return ds.existe(consulta);
        }

        public int bajaCategoria(Categoria cat)
        {
            SqlCommand comando = new SqlCommand();
            ArmarParametrosCategoriaBaja(ref comando, cat);
            return ds.EjecutarProcedimientoAlmacenado(comando, "spBajaCategoria");
        }
        private void ArmarParametrosCategoriaBaja(ref SqlCommand Comando, Categoria cat)
        {
            SqlParameter SqlParametros = new SqlParameter();
            SqlParametros = Comando.Parameters.Add("@ID", SqlDbType.Char);
            SqlParametros.Value = cat.IdCategoria;
        }

        public int agregarCategoria(Categoria cat)
        {
            SqlCommand comando = new SqlCommand();
            ArmarParametrosCategoriaAgregar(ref comando, cat);
            return ds.EjecutarProcedimientoAlmacenado(comando, "spAgregarCategoria");
        }
        private void ArmarParametrosCategoriaAgregar(ref SqlCommand Comando, Categoria cat)
        {
            SqlParameter SqlParametros = new SqlParameter();
            SqlParametros = Comando.Parameters.Add("@NOMBRE", SqlDbType.Char);
            SqlParametros.Value = cat.NombreCategoria;

            SqlParametros = Comando.Parameters.Add("@DESCRIPCION", SqlDbType.NVarChar);
            SqlParametros.Value = cat.Descripcion;
        }

        public int modificarCategoria(Categoria cat)
        {
            SqlCommand comando = new SqlCommand();
            ArmarParametrosCategoriaModificar(ref comando, cat);
            return ds.EjecutarProcedimientoAlmacenado(comando, "spModificarCategoria");
        }

        private void ArmarParametrosCategoriaModificar(ref SqlCommand Comando, Categoria cat)
        {
            SqlParameter SqlParametros = new SqlParameter();
            SqlParametros = Comando.Parameters.Add("@ID", SqlDbType.Char);
            SqlParametros.Value = cat.IdCategoria;

            SqlParametros = Comando.Parameters.Add("@NOMBRE", SqlDbType.Char);
            SqlParametros.Value = cat.NombreCategoria;

            SqlParametros = Comando.Parameters.Add("@DESCRIPCION", SqlDbType.NVarChar);
            SqlParametros.Value = cat.Descripcion;

            SqlParametros = Comando.Parameters.Add("@ESTADO", SqlDbType.NVarChar);
            SqlParametros.Value = cat.Estado;
        }
    }
}

/*
ALTER TABLE Categorias
ADD ACTIVO BIT
DEFAULT 1 NOT NULL
GO

create procedure spModificarCategoria
	(@ID char(5), @NOMBRE nvarchar(50), @DESCRIPCION nvarchar(50), @ESTADO bit)
AS
    UPDATE Categorias
	SET NOMBRE=@NOMBRE, DESCRIPCION = @DESCRIPCION, ACTIVO = @ESTADO
	WHERE ID_CATEGORIA=@ID
GO

CREATE PROCEDURE spBajaCategoriaYArticulos
	@ID CHAR(5)
AS
    UPDATE Categorias
	SET ACTIVO = 0
	WHERE ID_CATEGORIA = @ID

	UPDATE Articulos
	SET Estado_Articulo = 0
	WHERE ID_Categoria_Articulo = @ID
GO

CREATE PROCEDURE spAgregarCategoria
	(@NOMBRE nvarchar(50), @DESCRIPCION nvarchar(50))
AS
    INSERT INTO Categorias(ID_Categoria, Nombre, Descripcion)
	VALUES(CONCAT('CAT', (SELECT COUNT(*) FROM Categorias)), @NOMBRE, @DESCRIPCION)
GO
*/
