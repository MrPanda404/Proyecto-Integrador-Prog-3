using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Entidades;
using Negocio;

namespace GRUPO7_TPINTEGRADOR
{
    public partial class HistorialVentas : System.Web.UI.Page
    {
        private NegocioTransaccion negocioT = new NegocioTransaccion();
        protected void Page_Load(object sender, EventArgs e)
        {
            estaConectado();
            if (!IsPostBack)
            {
                resetFiltros();
                cargarGrid();
                cargarDDLAnios();
                CargarEstadisticaVenta();
            }
        }

        private void cargarGrid()
        {
            string idVendedor = ((Usuario)Session["Usuario"]).Id;
            DateTime fechaInicio = (DateTime)Session["filtroFechaIncio"];
            DateTime fechaFin = (DateTime)Session["filtroFechaFin"];
            decimal totalMin = (decimal)Session["filtroTotalMin"];
            decimal totalMax = (decimal)Session["filtroTotalMax"];

            gvVentas.DataSource = negocioT.getVentas(idVendedor, fechaInicio, fechaFin, totalMin, totalMax);
            gvVentas.DataBind();
        }

        private void cargarDDLAnios()
        {
            string idVendedor = ((Usuario)Session["Usuario"]).Id;
            DataTable data = negocioT.AniosConVentas(idVendedor);
            ddlAnios.DataSource = data; 
            ddlAnios.DataValueField = "Anio";
            ddlAnios.DataBind();
            ddlAnios.Items.Insert(0 , "-- Seleccionar Año con Ventas --");
            ddlAnios.SelectedIndex = 1;

            cargarDDLMeses();
        }

        private void cargarDDLMeses()
        {
            string idVendedor = ((Usuario)Session["Usuario"]).Id;
            int anio;
            try
            {
                anio = Convert.ToInt32(ddlAnios.SelectedValue.ToString());
            }
            catch
            {
                anio = -1;
            }

            if (anio != -1)
            {
                ddlMeses.DataSource = negocioT.MesesConVentas(idVendedor, anio);
                ddlMeses.DataTextField = "Mes";
                ddlMeses.DataValueField = "nroMes";
                ddlMeses.DataBind();
            }

            ddlMeses.Items.Insert(0 , "-- Seleccionar Mes con Ventas --");
            ddlMeses.SelectedIndex = 0;
        }
        private void CargarEstadisticaVenta()
        {
            string idVendedor = ((Usuario)Session["Usuario"]).Id;

            int anio;
            try
            {
                anio = Convert.ToInt32(ddlAnios.SelectedValue);
            }
            catch
            {
                anio = -1;
            }

            int mes;
            try
            {
                mes = Convert.ToInt32(ddlMeses.SelectedValue);
            }
            catch
            {
                mes = -1;
            }
            
            if (anio == -1)
            {
                lblRecaudado.Text = "No ha realizado ventas.";
                return;
            }

            DataTable datos = negocioT.EstadisticasVentasPorMes(idVendedor, anio, mes);
            if (datos == null)
            {
                lblRecaudado.Text = "No se han encontrado ventas.";
                return;
            }

            string texto = "Cantidad de artículos vendidos: " + datos.Rows[0]["Articulos Vendidos"];
            texto += "<br/> Total Recaudado: $" + datos.Rows[0]["Total Recaudado"];

            lblRecaudado.Text = texto;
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
            else
                Server.Transfer("~/Home.aspx");
        }

        protected void gvVentas_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "verDetalle")
            {
                NegocioTransaccion negocio = new NegocioTransaccion();
                int nroTransaccion = Convert.ToInt32(e.CommandArgument.ToString());
                Session["verVenta"] = negocio.getTransaccion(nroTransaccion);
                Server.Transfer("~/webFormsUSER/verDetalleVenta.aspx");
            }
            if (e.CommandName == "verUsuario")
            {
                Response.Redirect("~/webFormsUSER/verUsuario.aspx?user=" + e.CommandArgument.ToString());
            }
        }

        protected void btnAplicarFiltro_Click(object sender, EventArgs e)
        {
            Page.Validate("Filtros");
            if (!Page.IsValid) return;

            if (fechaInicio.SelectedDate != DateTime.MinValue)
                Session["filtroFechaIncio"] = fechaInicio.SelectedDate;
            else 
                Session["filtroFechaIncio"] = DateTime.MinValue;

            if (fechaFin.SelectedDate != DateTime.MinValue)
                Session["filtroFechaFin"] = fechaFin.SelectedDate;
            else
                Session["filtroFechaFin"] = DateTime.MinValue;

            if (txtTotalMin.Text.Trim() != "")
                Session["filtroTotalMin"] = Convert.ToDecimal(txtTotalMin.Text);
            else
                Session["filtroTotalMin"] = (decimal)(-1);

            if (txtTotalMax.Text.Trim() != "")
                Session["filtroTotalMax"] = Convert.ToDecimal(txtTotalMax.Text);
            else
                Session["filtroTotalMax"] = (decimal)(-1);

            resetTxtFiltros();
            cargarGrid();
        }

        private void resetFiltros()
        {
            Session["filtroTotalMin"] = (decimal)(-1);
            Session["filtroTotalMax"] = (decimal)(-1);
            Session["filtroFechaIncio"] = DateTime.MinValue;
            Session["filtroFechaFin"] = DateTime.MinValue;
        }

        private void resetTxtFiltros()
        {
            txtTotalMax.Text = "";
            txtTotalMin.Text = "";
            fechaInicio.SelectedDate = DateTime.MinValue;
            fechaFin.SelectedDate = DateTime.MinValue;
        }

        protected void btnQuitarFiltro_Click(object sender, EventArgs e)
        {
            resetFiltros();
            resetTxtFiltros();
            cargarGrid();
        }

        protected void gvVentas_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvVentas.PageIndex = e.NewPageIndex;
            cargarGrid();
        }

        protected void ddlMeses_SelectedIndexChanged(object sender, EventArgs e)
        {
            CargarEstadisticaVenta();
        }

        protected void ddlAnios_SelectedIndexChanged(object sender, EventArgs e)
        {
            cargarDDLMeses();
            CargarEstadisticaVenta();
        }

        protected void btnEstadistica_Click(object sender, EventArgs e)
        {
            CargarEstadisticaVenta();
        }
    }
}