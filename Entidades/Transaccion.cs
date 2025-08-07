using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Entidades
{
    public class Transaccion
    {
        private int idTransaccion;
        private string idComprador;
        private decimal total;
        private DateTime fecha;
        public Transaccion()
        {
        }
        public int IdTransaccion { get => idTransaccion; set => idTransaccion = value; }
        public string IdComprador { get => idComprador; set => idComprador = value; }
        public decimal Total { get => total; set => total = value; }
        public DateTime Fecha { get => fecha; set => fecha = value; }
    }
}
