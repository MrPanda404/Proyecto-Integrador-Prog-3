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
    public partial class verDetalleCompra : System.Web.UI.Page
    {
        NegocioDetalleTransaccion neg = new NegocioDetalleTransaccion();
        protected void Page_Load(object sender, EventArgs e)
        {
            estaConectado();
            if (!IsPostBack)
            {
                cargarDetalles();
            }
        }

        public void estaConectado()
        {
            if (Session["Usuario"] != null)
            {
                Usuario usuario = (Usuario)Session["Usuario"];

                if (!IsPostBack)
                {
                    hlPerfil.Text = usuario.User;
                    hlPerfil.NavigateUrl = "/MiCuenta.aspx";
                    hlSesion.Text = "Cerrar Session";
                    hlSesion.NavigateUrl = "/CerrarSesion.aspx";
                }
            }
            else Server.Transfer("~/Principal.aspx");
        }

        protected void cargarDetalles()
        {
            Usuario user = (Usuario)Session["Usuario"];
            if (Session["verCompra"] == null)
            {
                Server.Transfer("~/webFormsUSER/HistorialCompras.aspx");
            }

            Transaccion transaccion = (Transaccion)Session["verCompra"];
            lblTransaccion.Text += transaccion.IdTransaccion;
            lblFecha.Text += transaccion.Fecha.ToString("D");
            lblTotal.Text += "$" + transaccion.Total;

            gvDetalleCompra.DataSource = neg.getDetallesCompra(transaccion.IdTransaccion);
            gvDetalleCompra.DataBind();
        }

        protected void gvDetalleCompra_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "verUsuario")
            {
                Response.Redirect("~/webFormsUSER/verUsuario.aspx?user=" + e.CommandArgument.ToString());
            }
            if (e.CommandName == "verArticulo")
            {
                Session["Articulo"] = e.CommandArgument.ToString();
                Response.Redirect("~/webFormsUSER/verArticulo.aspx");
            }
        }

        protected void gvDetalleCompra_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvDetalleCompra.PageIndex = e.NewPageIndex;
            cargarDetalles();
        }
    }
}