using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Entidades;
using Negocio;

namespace GRUPO7_TPINTEGRADOR.webFormsUSER
{
    public partial class verUsuario : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            estaConectado();
            if (!IsPostBack)
            {
                Session["filtroNombre"] = null;
                cargarUser();
                cargarGrid();
            }
        }

        protected void cargarUser()
        {
            Usuario user = getUser();
            if (user.User == null)
            {
                lblNombre.Text = "No se encontró el usuario";
                return;
            }

            Page.Title = "Usuario: " + user.User;

            lblNombre.Text = "Usuario: " + user.User;
            lblTelefono.Text = "Teléfono: " + user.Telefono;
            lblCorreo.Text = "Correo: " + user.Mail;
        }

        protected Usuario getUser()
        {
            string nombreUser = Request.QueryString["user"];
            NegocioUsuario neg = new NegocioUsuario();
            Usuario user = neg.get(nombreUser);
            return user;
        }

        protected void cargarGrid()
        {
            NegocioArticulo negArt = new NegocioArticulo();
            Usuario user = getUser();
            string nombre = (string)Session["filtroNombre"];
            gvPublicaciones.DataSource = negArt.getTablaVendedor(user.Id, nombre);
            gvPublicaciones.DataBind();
        }

        protected void btnMostrarTodos_Click(object sender, EventArgs e)
        {
            Session["filtroNombre"] = null;
            txtBuscar.Text = "";
            cargarGrid();
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            if (txtBuscar.Text.Trim() != "")
                Session["filtroNombre"] = txtBuscar.Text.Trim();
            else
                Session["filtroNombre"] = null;

            txtBuscar.Text = "";
            cargarGrid();
        }

        public void estaConectado()
        {
            if (Session["Usuario"] != null)
            {
                Usuario usuario = (Usuario)Session["Usuario"];
                if (usuario.Admin) Server.Transfer("~/webFormsADMIN/HomeADMIN.aspx");

                hlPerfil.Text = usuario.User;
                hlPerfil.NavigateUrl = "/MiCuenta.aspx";
                hlSesion.Text = "Cerrar Session";
                hlSesion.NavigateUrl = "/CerrarSesion.aspx";
            }
        }

        protected void gvPublicaciones_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvPublicaciones.PageIndex = e.NewPageIndex;
            cargarGrid();
        }

        protected void gvPublicaciones_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "cmdVerArticulo")
            {
                Session["Articulo"] = e.CommandArgument.ToString();
                Server.Transfer("verArticulo.aspx");
            }
        }
    }
}