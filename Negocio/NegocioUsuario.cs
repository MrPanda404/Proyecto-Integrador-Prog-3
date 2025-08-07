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
    public class NegocioUsuario
    {
        DaoUsuario dao = new DaoUsuario();
        public DataTable getTabla(string name = null, bool activo = true, bool admin = false)
        {
            return dao.getTablaUsuarios(name, activo, admin);
        }

        public Usuario get(string nombre)
        {
            Usuario user = new Usuario();
            user.User = nombre;
            if (dao.existeUsuarioNombre(user))
                return dao.getUsuario(user);
            else
            {
                user.User = null;
                return user;
            }
        }

        public Usuario getXid(string id)
        {
            Usuario user = new Usuario();
            user.Id = id;
            if (dao.existeUsuarioId(user))
                return dao.getUsuarioId(user);
            else
            {
                user.Id = null;
                return user;
            }
        }

        public Usuario iniciarSesion(Usuario user)
        {
            if (!dao.existeUsuarioNombre(user))
            {
                user.User = null;
                return user;
            }
            else if (!dao.checkearPassword(user))
            {
                user.Pw = null;
                return user;
            }

            return dao.getUsuario(user);
        }

        public bool bajaUsuario(string id)
        {
            Usuario us = new Usuario();
            us.Id = id;
            int op = 0;
            if (dao.existeUsuarioId(us))
            {
                op = dao.bajaUsuario(us);
            }

            if (op == 1)
                return true;
            else
                return false;
        }

        public int agregarUsuario(Usuario us)
        {
            int cantFilas = 0;
            if (dao.existeUsuarioNombre(us))
                cantFilas = -1;
            else if (dao.existeMail(us))
                cantFilas = -2;
            else
                cantFilas = dao.agregarUsuario(us);

            return cantFilas;
        }

        public int modificarUsuario(Usuario us)
        {
            int cantFilas = 0;
            if (!dao.existeMailModificar(us))
            {
                if (!dao.existeNombreModificar(us))
                    cantFilas = dao.modificarUsuario(us);
                else
                    cantFilas += -2;
            }
            else
                cantFilas += -1; // ya existe ese mail en otra cuenta

            return cantFilas;
        }

    }
}
