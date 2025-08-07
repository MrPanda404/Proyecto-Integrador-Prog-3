using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;
using Entidades;

namespace GRUPO7_TPINTEGRADOR
{
    public partial class Registro : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] != null)
            {
                Response.Redirect("~/Home.aspx");
            } 
        }

        protected void btnRegistrar_Click(object sender, EventArgs e)
        {
            Usuario us = new Usuario();
            NegocioUsuario negocioUs = new NegocioUsuario();

            Page.Validate();

            if (Page.IsValid)
            {
                us.User = txtUser.Text.Trim();
                us.Mail = txtMail.Text.Trim();
                us.Telefono = txtTel.Text.Trim();
                us.Direccion = txtDirec.Text.Trim();
                us.Activo = true;
                us.Pw = BCrypt.Net.BCrypt.EnhancedHashPassword(txtPass.Text, 12);

                int added = negocioUs.agregarUsuario(us);
                if (added == 1)
                {
                    lblExito.Text = "Usuario registrado correctamente";
                }
                else if (added == -1)
                {
                    lblExito.Text = "El nombre de usuario ya está en uso";
                }
                else if (added == -2)
                {
                    lblExito.Text = "Correo ya está en uso";
                }
                else
                {
                    lblExito.Text = "Error al registrar el usuario";
                }
                limpiarControles();
            }
        }

        public void limpiarControles()
        {
            txtUser.Text = "";
            txtTel.Text = "";
            txtRepite.Text = "";
            txtPass.Text = "";
            txtMail.Text = "";
            txtDirec.Text = "";
        }

        protected void btnVolver_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Principal.aspx");
        }
    }
}