using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Entidades;
using BCrypt;

namespace Dao
{
    public class DaoUsuario
    {
        AccesoDatos ds = new AccesoDatos();
        public Usuario getUsuario(Usuario usuario)
        {
            string consulta = "SELECT * FROM Usuarios WHERE NOMBRE='" + usuario.User + "'";
            DataTable tabla = ds.ObtenerTabla("Usuarios", consulta);
            usuario.Id = tabla.Rows[0][0].ToString();
            usuario.User = tabla.Rows[0][1].ToString();
            usuario.Mail = tabla.Rows[0][2].ToString();
            usuario.Telefono = tabla.Rows[0][3].ToString();
            usuario.Direccion = tabla.Rows[0][4].ToString();
            usuario.Admin = Convert.ToBoolean(tabla.Rows[0][5].ToString());
            usuario.Activo = Convert.ToBoolean(tabla.Rows[0][6].ToString());
            usuario.Pw = tabla.Rows[0][7].ToString();
            return usuario;
        }

        public Usuario getUsuarioId(Usuario usuario)
        {
            string consulta = "SELECT * FROM Usuarios WHERE ID_USUARIO='" + usuario.Id + "'";
            DataTable tabla = ds.ObtenerTabla("Usuarios", consulta);
            usuario.Id = tabla.Rows[0][0].ToString();
            usuario.User = tabla.Rows[0][1].ToString();
            usuario.Mail = tabla.Rows[0][2].ToString();
            usuario.Telefono = tabla.Rows[0][3].ToString();
            usuario.Direccion = tabla.Rows[0][4].ToString();
            usuario.Admin = Convert.ToBoolean(tabla.Rows[0][5].ToString());
            usuario.Activo = Convert.ToBoolean(tabla.Rows[0][6].ToString());
            usuario.Pw = tabla.Rows[0][7].ToString();
            return usuario;
        }


        public Boolean existeUsuarioNombre( Usuario usuario)
        {
            String consulta = "SELECT ID_USUARIO FROM Usuarios WHERE NOMBRE='" + usuario.User + "'";
            return ds.existe(consulta);
        }

        public bool existeUsuarioId( Usuario usuario)
        {
            string consulta = "SELECT ID_USUARIO FROM Usuarios WHERE ID_USUARIO='" + usuario.Id + "'";
            return ds.existe(consulta);
        }

        public bool existeMail( Usuario usuario)
        {
            string consulta = "SELECT ID_USUARIO FROM Usuarios WHERE CORREO='" + usuario.Mail + "'";
            return ds.existe(consulta);
        }

        public bool existeMailModificar( Usuario usuario)
        {
            string consulta = "SELECT ID_USUARIO FROM Usuarios WHERE CORREO='" + usuario.Mail + "' AND ID_USUARIO<>'" + usuario.Id + "'";
            return ds.existe(consulta);
        }

        public bool existeNombreModificar( Usuario usuario)
        {
            string consulta = "SELECT ID_USUARIO FROM Usuarios WHERE NOMBRE='" + usuario.User + "' AND ID_USUARIO<>'" + usuario.Id + "'";
            return ds.existe(consulta);
        }

        public bool checkearPassword( Usuario usuario) 
        {

            string consulta = "SELECT PASSWORD FROM Usuarios WHERE NOMBRE='" + usuario.User + "'";

            string hashedPassword = ds.ObtenerContraseña(consulta);

            if (BCrypt.Net.BCrypt.EnhancedVerify(usuario.Pw, hashedPassword))
            {
                return true;
            }

            return false;
        }

        public DataTable getTablaUsuarios(string name = null, bool activo = true, bool admin = false)
        {
            string consulta = "SELECT * FROM Usuarios WHERE ACTIVO='" + (activo ? 1 : 0) + "'";
            if (admin)
            {
                consulta += " AND ADMINISTRADOR=1";
            }
            if (name != null)
            {
                consulta += " AND NOMBRE LIKE '%" + name + "%'";
            }
            DataTable tabla = ds.ObtenerTabla("Usuarios", consulta);
            return tabla;
        }

        public int modificarUsuario( Usuario us)
        {
            SqlCommand comando = new SqlCommand();
            ArmarParametrosUsuarioModificar( comando, us);
            return ds.EjecutarProcedimientoAlmacenado(comando, "spModificarUsuario");
        }
        private void ArmarParametrosUsuarioModificar( SqlCommand Comando, Usuario us)
        {
            SqlParameter SqlParametros = new SqlParameter();
            SqlParametros = Comando.Parameters.Add("@ID", SqlDbType.Char);
            SqlParametros.Value = us.Id;

            SqlParametros = Comando.Parameters.Add("@NOMBRE", SqlDbType.NVarChar);
            SqlParametros.Value = us.User;

            SqlParametros = Comando.Parameters.Add("@CORREO", SqlDbType.NVarChar);
            SqlParametros.Value = us.Mail;

            SqlParametros = Comando.Parameters.Add("@TELEFONO", SqlDbType.Char);
            SqlParametros.Value = us.Telefono;

            SqlParametros = Comando.Parameters.Add("@DIRECCION", SqlDbType.NVarChar);
            SqlParametros.Value = us.Direccion;

            SqlParametros = Comando.Parameters.Add("@PASSWORD", SqlDbType.NVarChar);
            SqlParametros.Value = us.Pw;

            SqlParametros = Comando.Parameters.Add("@ADMIN", SqlDbType.Bit);
            SqlParametros.Value = us.Admin;

            SqlParametros = Comando.Parameters.Add("@ESTADO", SqlDbType.Bit);
            SqlParametros.Value = us.Activo;
        }

        public int bajaUsuario( Usuario us)
        {
            SqlCommand comando = new SqlCommand();
            ArmarParametrosUsuarioBaja( comando, us);
            return ds.EjecutarProcedimientoAlmacenado(comando, "spBajaUsuario");
        }

        private void ArmarParametrosUsuarioBaja( SqlCommand Comando, Usuario us)
        {
            SqlParameter SqlParametros = new SqlParameter();
            SqlParametros = Comando.Parameters.Add("@ID", SqlDbType.Char);
            SqlParametros.Value = us.Id;
        }

        public int agregarUsuario( Usuario us)
        {
            SqlCommand comando = new SqlCommand();
            ArmarParametrosUsuarioAgregar( comando, us);
            return ds.EjecutarProcedimientoAlmacenado(comando, "spAgregarUsuario");
        }

        private void ArmarParametrosUsuarioAgregar( SqlCommand Comando,Usuario us)
        {
            SqlParameter SqlParametros = new SqlParameter();
            SqlParametros = Comando.Parameters.Add("@NOMBRE", SqlDbType.NVarChar);
            SqlParametros.Value = us.User;

            SqlParametros = Comando.Parameters.Add("@CORREO", SqlDbType.NVarChar);
            SqlParametros.Value = us.Mail;

            SqlParametros = Comando.Parameters.Add("@TELEFONO", SqlDbType.Char);
            SqlParametros.Value = us.Telefono;

            SqlParametros = Comando.Parameters.Add("@DIRECCION", SqlDbType.NVarChar);
            SqlParametros.Value = us.Direccion;

            SqlParametros = Comando.Parameters.Add("@PASSWORD", SqlDbType.NVarChar);
            SqlParametros.Value = us.Pw;
        }
    }
}

//CREATE PROCEDURE spAgregarUsuario
//	(@NOMBRE nvarchar(50), @CORREO nvarchar(50), @TELEFONO char(20), @DIRECCION nvarchar(50), @PASSWORD nvarchar(50))
//AS
//    INSERT INTO Usuarios(ID_USUARIO, NOMBRE, CORREO, TELEFONO, DIRECCION, PASSWORD)
//	VALUES(CONCAT('US', (SELECT COUNT(*) FROM Usuarios)), @NOMBRE, @CORREO, @TELEFONO, @DIRECCION, @PASSWORD)
//GO

//create procedure spModificarUsuario
//	(@ID char(5), @NOMBRE nvarchar(50), @CORREO nvarchar(50), @TELEFONO char(20), 
//	 @DIRECCION nvarchar(50), @PASSWORD nvarchar(50), @ADMIN bit, @ESTADO bit)
//AS
//    UPDATE Usuarios
//	SET NOMBRE=@NOMBRE, CORREO = @CORREO, TELEFONO = @TELEFONO,
//    DIRECCION = @DIRECCION, PASSWORD = @PASSWORD, ADMINISTRADOR = @ADMIN, ACTIVO = @ESTADO
//	WHERE ID_USUARIO=@ID
//GO

//create procedure spBajaUsuario
//	@ID char(5)
//AS
//    UPDATE Usuarios SET ACTIVO=0
//	WHERE ID_USUARIO=@ID
//GO
