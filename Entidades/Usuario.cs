using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Entidades
{
    public class Usuario
    {
        private string id;
        private string user;
        private string pw;
        private string mail;
        private string telefono;
        private string direccion;
        private bool admin;
        private bool activo;

        public Usuario()
        {
        }

        public string Id { get => id; set => id = value; }
        public string User { get => user; set => user = value; }
        public string Pw { get => pw; set => pw = value; }
        public string Mail { get => mail; set => mail = value; }
        public string Telefono { get => telefono; set => telefono = value; }
        public string Direccion { get => direccion; set => direccion = value; }
        public bool Admin { get => admin; set => admin = value; }
        public bool Activo { get => activo; set => activo = value; }
    }
}
