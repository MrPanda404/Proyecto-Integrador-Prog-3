using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Entidades;
using Negocio;

namespace GRUPO7_TPINTEGRADOR
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        private NegocioUsuario negocioUsuario = new NegocioUsuario();
        protected void Page_Load(object sender, EventArgs e)
        {
            estaConectado();
            txtMail.Enabled = false;
            txtPass.Enabled = false;
            txtRepite.Enabled = false;
            txtTel.Enabled = false;
            txtDirec.Enabled = false;



        }

        public void estaConectado()
        {
            if (Session["Usuario"] != null)
            {
                Usuario usuario = (Usuario)Session["Usuario"];

                hlPerfil.Text = usuario.User;
                hlPerfil.NavigateUrl = "/MiCuenta.aspx";
                hlSesion.Text = "Cerrar Session";
                hlSesion.NavigateUrl = "/CerrarSesion.aspx";
            }
            else
                Server.Transfer("/Principal.aspx");
        }

        public void limpiarControles()
        {
            txtMail.Text = "";
            txtPass.Text = "";
            txtRepite.Text = "";
            txtDirec.Text = "";
            txtTel.Text = "";
        }
        protected void MostrarDatos() 
        {
            Usuario usuario = (Usuario)Session["Usuario"];
            txtMail.Text = usuario.Mail;
            txtPass.Text = usuario.Pw;
            txtTel.Text = usuario.Telefono;
            txtDirec.Text = usuario.Direccion;
        }
        public void ModificarUsuario(Usuario usuario)
        {
            int mod = negocioUsuario.modificarUsuario(usuario);
            limpiarControles();

            if (mod == 1)
            {
                lblMensaje.Text = "La modificación fue exitosa";

            }
            else if (mod == -1)
                lblMensaje.Text = "Ese mail ya está en uso.";
            else if (mod == -2)
                lblMensaje.Text = "Ese nombre de usuario ya está en uso.";
            else if (mod == -3)
                lblMensaje.Text = "Ese nombre de usuario y mail ya están en uso.";
            else
            {
                lblMensaje.Text = "No se pudo realizar la modificación";

            }
        }

        protected void btnMail_Click(object sender, EventArgs e)
        {
            Usuario usuario = (Usuario)Session["Usuario"];

            Page.Validate("GrupoMail");
            if (Page.IsValid)
            {
                usuario.Mail = txtMail.Text;
                ModificarUsuario(usuario);
            }
        }

        protected void btnPass_Click(object sender, EventArgs e)
        {
            Usuario usuario = (Usuario)Session["Usuario"];

            Page.Validate("GrupoPass");
            if (Page.IsValid)
            {
                usuario.Pw = BCrypt.Net.BCrypt.EnhancedHashPassword(txtPass.Text);
                ModificarUsuario(usuario);
            }
        }

        protected void btnTel_Click(object sender, EventArgs e)
        {
            Usuario usuario = (Usuario)Session["Usuario"];

            Page.Validate("GrupoTel");
            if (Page.IsValid)
            {
                usuario.Telefono = txtTel.Text;
                ModificarUsuario(usuario);
            }
        }

        protected void btnDirec_Click(object sender, EventArgs e)
        {
            Usuario usuario = (Usuario)Session["Usuario"];

            Page.Validate("GrupoDirec");
            if (Page.IsValid)
            {
                usuario.Direccion = txtDirec.Text;
                ModificarUsuario(usuario);
            }
        }

        protected void btnValidarMod_Click(object sender, EventArgs e)
        {
            Usuario usuario = (Usuario)Session["Usuario"];
            MostrarDatos();

            if (BCrypt.Net.BCrypt.EnhancedVerify(txtIngresarPass.Text, usuario.Pw))
            {
                txtMail.Enabled = true;
                txtPass.Enabled = true;
                txtRepite.Enabled = true;
                txtTel.Enabled = true;
                txtDirec.Enabled = true;
            }
        }
    }
}