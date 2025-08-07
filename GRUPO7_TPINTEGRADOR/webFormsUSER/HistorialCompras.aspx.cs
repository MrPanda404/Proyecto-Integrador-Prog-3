using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.DataVisualization.Charting;
using Entidades;
using Negocio;
using System.Data;
using System.Configuration;

namespace GRUPO7_TPINTEGRADOR.webFormsUSER
{
    public partial class HistorialCompras : System.Web.UI.Page
    {
        NegocioTransaccion negTr = new NegocioTransaccion();

        protected void Page_Load(object sender, EventArgs e)
        {
            estaConectado();
            if (!IsPostBack)
            {
                resetFiltros();
                cargarGrid();
                cargarDdlAnios();
                //año actual como default;
                cargarChart(DateTime.Now.Year);
            }
        }

        private void cargarGrid()
        {
            string idVendedor = ((Usuario)Session["Usuario"]).Id;
            DateTime fechaInicio = (DateTime)Session["filtroFechaIncio"];
            DateTime fechaFin = (DateTime)Session["filtroFechaFin"];
            decimal totalMin = (decimal)Session["filtroTotalMin"];
            decimal totalMax = (decimal)Session["filtroTotalMax"];

            gvCompras.DataSource = negTr.getTablaporUsuario(idVendedor, fechaInicio, fechaFin, totalMin, totalMax);
            gvCompras.DataBind();
        }

        private void cargarChart(int anioSelecionado)
        {
            string idcomprador = ((Usuario)Session["Usuario"]).Id;
            DataTable tabla = negTr.cargarChart(anioSelecionado, idcomprador);
            Series series = chartVentasPorMes.Series["Series1"];
            foreach (DataRow row in tabla.Rows)
            {
                series.Points.AddXY(row["Mes"].ToString(), row["CantidadCompras"]);
            }
        }

        private void cargarDdlAnios()
        {
            ddlAnios.DataSource = negTr.cargarDdlAnios();
            ddlAnios.DataTextField = "Anio";
            ddlAnios.DataValueField = "Anio";
            ddlAnios.SelectedValue = DateTime.Now.Year.ToString();
            ddlAnios.DataBind();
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
            else Server.Transfer("~/Home.aspx");
        }

        protected void gvCompras_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "verDetalleCompra")
            {
                int nroTransaccion = Convert.ToInt32(e.CommandArgument.ToString());
                NegocioTransaccion negocio = new NegocioTransaccion();
                Session["verCompra"] = negocio.getTransaccion(nroTransaccion);
                Server.Transfer("~/webFormsUSER/verDetalleCompra.aspx");
            }
        }

        protected void ddlAnios_SelectedIndexChanged(object sender, EventArgs e)
        {
            int anioSeleccionado = Convert.ToInt32(ddlAnios.SelectedValue);
            cargarChart(anioSeleccionado);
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
            cargarChart(DateTime.Now.Year);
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
            cargarChart(DateTime.Now.Year);
        }

        protected void gvCompras_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvCompras.PageIndex = e.NewPageIndex;
            cargarGrid();
        }
    }
}