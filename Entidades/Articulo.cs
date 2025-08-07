using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Entidades
{
    public class Articulo
    {
        private string idVendedor;
        private string codArticulo;
        private string nombre;
        private string descripcion;
        private string imagenUrl;
        private Categoria categoria;
        private decimal precio;
        private int stock;
        private bool estado;

        public Articulo()
        {
        }

        public string IdVendedor { get => idVendedor; set => idVendedor = value; }
        public string CodArticulo { get => codArticulo; set => codArticulo = value; }
        public string Nombre { get => nombre; set => nombre = value; }
        public string Descripcion { get => descripcion; set => descripcion = value; }
        public decimal Precio { get => precio; set => precio = value; }
        public int Stock { get => stock; set => stock = value; }
        public Categoria Categoria { get => categoria; set => categoria = value; }
        public bool Estado { get => estado; set => estado = value; }
        public string ImagenUrl { get => imagenUrl; set => imagenUrl = value; }
    }
}
