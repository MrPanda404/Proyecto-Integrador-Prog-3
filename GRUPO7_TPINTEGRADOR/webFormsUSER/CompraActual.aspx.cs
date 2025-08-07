using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Entidades;
using Negocio;

namespace GRUPO7_TPINTEGRADOR.webFormsUSER
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            estaConectado();
            if (!IsPostBack)
            {
                cargarGrid();
            }
        }
        public void estaConectado()
        {
            if (Session["Usuario"] != null)
            {
                Usuario usuario = (Usuario)Session["Usuario"];
                //if (usuario.Admin) Server.Transfer("~/webFormsADMIN/HomeADMIN.aspx");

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

        protected void cargarGrid()
        {
            DataTable dt = (DataTable)Session["CarritoCompras"];
            ViewState["dt1"] = dt;
            gvCompraActual.DataSource = dt;
            gvCompraActual.DataBind();
        }

        protected void gvCompraActual_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Eliminar")
            {
                DataTable carrito = (DataTable)Session["CarritoCompras"];
                int fila = Convert.ToInt32(e.CommandArgument);
                DataRow row = carrito.Rows[fila];
                carrito.Rows.Remove(row);
            }
            if (e.CommandName == "verArticulo")
            {
                Session["Articulo"] = e.CommandArgument.ToString();
                Response.Redirect("~/webFormsUSER/verArticulo.aspx");
            }
            cargarGrid();
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            Session["CarritoCompras"] = null;
            cargarGrid();
        }

        protected void btnCompra_Click(object sender, EventArgs e)
        {
            DataTable carrito = (DataTable)Session["CarritoCompras"];
            if (carrito == null)
            {
                lblMensaje.Text = "Debe seleccionar productos para realizar una compra.";
                return;
            }

            // Checkear stock
            //if (chequearStock(carrito))
            //{
            //    lblMensaje.Text = "Las cantidades que requiere comprar no se encuentran en stock";
            //    return;
            //}

            int nroTransaccion = armarTransaccion();

            NegocioDetalleTransaccion negDT = new NegocioDetalleTransaccion();
            foreach (DataRow row in carrito.Rows)
            {
                DetalleTransaccion dtr = armarDT(row, nroTransaccion);
                negDT.agregarDT(dtr);
            }
            lblMensaje.Text = "Compra realizada con exito.";
            Session["CarritoCompras"] = null;
            cargarGrid();
        }

        protected int armarTransaccion()
        {
            Transaccion transaccion = new Transaccion();
            transaccion.IdComprador = ((Usuario)Session["Usuario"]).Id;
            transaccion.Total = calcularTotal();

            NegocioTransaccion negTr = new NegocioTransaccion();
            return negTr.agregarTransaccion(transaccion);
        }

        protected decimal calcularTotal()
        {
            DataTable carrito = (DataTable)Session["CarritoCompras"];
            decimal total = 0;
            foreach (DataRow row in carrito.Rows)
            {
                total += (Convert.ToDecimal(row["Precio"])) * (Convert.ToInt32(row["Cantidad"]));
            }
            return total;
        }

        protected DetalleTransaccion armarDT(DataRow articulo, int nroTransaccion)
        {
            DetalleTransaccion dtran = new DetalleTransaccion();
            dtran.IdTransaccion = nroTransaccion;
            Articulo art = new Articulo();
            art.CodArticulo = articulo["ID Articulo"].ToString();
            dtran.Articulo = art;
            dtran.PrecioUnitario = Convert.ToDecimal(articulo["Precio"]);
            dtran.Cantidad = Convert.ToInt32(articulo["Cantidad"]);
            return dtran;
        }
        protected void btnMenorPrecio_Click(object sender, EventArgs e)
        {
            if (ViewState["dt1"] != null)
            {
                DataTable dt = (DataTable)ViewState["dt1"];
                dt.DefaultView.Sort = "Precio ASC";
                gvCompraActual.DataSource = dt;
                gvCompraActual.DataBind();
            }
        }

        protected void btnMayorPrecio_Click(object sender, EventArgs e)
        {
            if (ViewState["dt1"] != null)
            {
                DataTable dt = (DataTable)ViewState["dt1"];
                dt.DefaultView.Sort = "Precio DESC";
                gvCompraActual.DataSource = dt;
                gvCompraActual.DataBind();
            }
        }

        protected void gvCompraActual_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvCompraActual.PageIndex = e.NewPageIndex;
            cargarGrid();
        }
    }
}