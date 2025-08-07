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
    public class NegocioCategoria
    {
        DaoCategoria dao = new DaoCategoria();
        public DataTable getTabla(string name=null, bool activo = true)
        {
            return dao.getTablaCategorias(name, activo);
        }

        public Categoria get(string codigo)
        {
            Categoria cat = new Categoria();
            cat.IdCategoria = codigo;
            if (dao.existeCategoria(cat))
                return dao.getCategoria(cat);
            else
            {
                cat = null;
                return cat;
            }
        }
        public int agregarCategoria(Categoria cat)
        { 
        int cantFilas = 0;
            if (dao.existeCategoria(cat))
                cantFilas = -1;
            else
                cantFilas = dao.agregarCategoria(cat);

            return cantFilas;
        }
        public int modificarCategoria(Categoria cat)
        {
            DaoCategoria dat = new DaoCategoria();
            int cantFilas = 0;
            cantFilas = dao.modificarCategoria(cat);
            return cantFilas;
        }
        public bool bajaCategoria(string id)
        {
            Categoria cat = new Categoria();
            cat.IdCategoria = id;
            int op = 0;
            op = dao.bajaCategoria(cat);

            if (op == 1)
                return true;
            else
                return false;
        }
    }
}
