using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;
using Entidades;
using BCrypt;

namespace GRUPO7_TPINTEGRADOR
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] != null)
            {
                Usuario us = (Usuario)Session["Usuario"];
                Response.Redirect("~/Home.aspx");
            }
        }

        protected void btnInicio_Click(object sender, EventArgs e)
        {
            Page.Validate("GrupoLogin");
            if (Page.IsValid)
            {
                Usuario us = new Usuario();
                NegocioUsuario negocioUs = new NegocioUsuario();
                us.User = txtUser.Text;
                us.Pw = txtPass.Text;

                us = negocioUs.iniciarSesion(us);
                if (us.User == null)
                    lblnoExiste.Text = "El usuario ingresado no existe.";
                else if (us.Pw == null)
                    lblnoExiste.Text = "La contraseña ingresada es incorrecta.";
                else if (!us.Activo)
                    lblnoExiste.Text = "El usuario fue dado de baja.";
                else
                {
                    Session["Usuario"] = us;
                    Response.Redirect("~/Home.aspx");
                }

                txtUser.Text = "";
                txtPass.Text = "";
            }
        }
    }
}