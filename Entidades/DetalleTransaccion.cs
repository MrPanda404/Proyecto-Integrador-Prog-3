using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Entidades
{
    public class DetalleTransaccion
    {
        private int idTransaccion;
        private Articulo articulo;
        private int cantidad;
        private decimal precioUnitario;

        public DetalleTransaccion()
        {

        }

        public int IdTransaccion { get => idTransaccion; set => idTransaccion = value; }
        public Articulo Articulo { get => articulo; set => articulo = value; }
        public int Cantidad { get => cantidad; set => cantidad = value; }
        public decimal PrecioUnitario { get => precioUnitario; set => precioUnitario = value; }
    }
}
