using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Dao;
using Entidades;


namespace Negocio
{
   public class NegocioArticulo
    {
        DaoArticulo dao = new DaoArticulo();
        public DataTable getTabla(string nombre = null, string idCategoria = null, bool activo = true, decimal minPrecio = -1, decimal maxPrecio = -1, int minStock = -1, int maxStock = -1)
        {
            return dao.getTablaArticulos(nombre, idCategoria, activo, minPrecio, maxPrecio, minStock, maxStock);
        }

        public Articulo get(string codigo)
        {
            Articulo art = new Articulo();
            art.CodArticulo = codigo;
            if (dao.existeArticulo(art))
                return dao.getArticulo(art);
            else
            {
                art.CodArticulo = null;
                return art;
            }
        }

        public int agregarArticulo(Articulo art)
        {
            int cantFilas = 0;
            if (dao.ingresoArticuloRepetido(art))
                cantFilas = -1;
            else
                cantFilas = dao.AgregarArticulo(art);

            return cantFilas;
        }

        public int modificarArticulo(Articulo art)
        {
            int cantFilas = 0;
            cantFilas = dao.modificarArticulo(art);
            return cantFilas; 
        }

        public bool bajaArticulo(string id)
        {
            Articulo art = new Articulo();
            art.CodArticulo = id;
            int op = 0;
            if (dao.existeArticulo(art))
            {
                op = dao.bajaArticulo(art);
            }

            if (op == 1)
                return true;
            else
                return false;
        }

        public DataTable getTablaporUsuario(string idusuario, string nombre = null, string idCategoria = null, decimal minPrecio = -1, decimal maxPrecio = -1, int minStock = -1, int maxStock = -1)
        {
            return dao.getTablaArticulosUsuario(idusuario, nombre, idCategoria, minPrecio, maxPrecio, minStock, maxStock);
        }

        public DataTable getTablaVendedor(string idVendedor, string nombre = null)
        {
            return dao.getTablaArticulosVendedor(idVendedor, nombre);
        }

        public DataTable getArticulosConPocoStock(string idusuario)
        {
            return dao.getArticulosConPocoStock(idusuario);
        }

        public DataTable getTablaporCategoria(string idcategoria,string idarticulo)
        {
            return dao.getTablaArticulosCategoria(idcategoria,idarticulo);
        }

    }
}
