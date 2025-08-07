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
    public partial class verDetalle : System.Web.UI.Page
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
            if (Session["verVenta"] == null)
            {
                Server.Transfer("~/webFormsUSER/HistorialVentas.aspx");
            }

            Transaccion transaccion = (Transaccion)Session["verVenta"];
            lblTransaccion.Text += transaccion.IdTransaccion;
            NegocioUsuario negUser = new NegocioUsuario();
            Usuario comprador = negUser.getXid(transaccion.IdComprador);
            lblComprador.Text += comprador.User; 
            lblFecha.Text += transaccion.Fecha.ToString("D");
            lblTotal.Text += "$" + transaccion.Total;

            gvDetalleVenta.DataSource = neg.getDetalleVenta(transaccion.IdTransaccion, user.Id);
            gvDetalleVenta.DataBind();
        }

        protected void gvDetalleVenta_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvDetalleVenta.PageIndex = e.NewPageIndex;
            cargarDetalles();
        }

        protected void gvDetalleVenta_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "verArticulo")
            {
                Session["Articulo"] = e.CommandArgument.ToString();
                Response.Redirect("~/webFormsUSER/verArticulo.aspx");
            }
        }
    }
}