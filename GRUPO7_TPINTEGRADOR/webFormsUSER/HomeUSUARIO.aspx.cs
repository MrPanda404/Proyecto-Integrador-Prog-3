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
    public partial class WebForm2 : System.Web.UI.Page
    {
        NegocioArticulo negArt = new NegocioArticulo();

        protected void Page_Load(object sender, EventArgs e)
        {
            estaConectado();
            if (!IsPostBack)
            {
                resetFiltros();
                cargarDdlCat();
                cargarGrid();
            }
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

        public void cargarGrid()
        {
            string nombre = (string)Session["filtroNombre"];
            string idCategoria = (string)Session["filtroCat"];
            //bool activo = (bool)Session["filtroActivo"];
            decimal minPrecio = Convert.ToDecimal(Session["filtroMinP"].ToString());
            decimal maxPrecio = Convert.ToDecimal(Session["filtroMaxP"].ToString());
            //int minStock = (int)Session["filtroMinS"];
            //int maxStock = (int)Session["filtroMaxS"];
            lvArticulos.DataSource = negArt.getTabla(nombre, idCategoria, true, minPrecio, maxPrecio, 1);
            lvArticulos.DataBind();
        }

        public void cargarDdlCat()
        {
            NegocioCategoria negCat = new NegocioCategoria();
            ddlCategorias.DataSource = negCat.getTabla();
            ddlCategorias.DataTextField = "Nombre";
            ddlCategorias.DataValueField = "ID_Categoria";
            ddlCategorias.DataBind();
            ddlCategorias.Items.Insert(0, "-- Filtrar por Categoría --");
        }

        // FILTROS
        protected void btnAplicarFiltros_Click(object sender, EventArgs e)
        {
            Page.Validate("Filtros");
            if (!Page.IsValid) return;

            //if (chbBaja.Checked)
            //    Session["filtroActivo"] = false;
            //else
            //    Session["filtroActivo"] = true;

            if (ddlCategorias.SelectedValue != "-- Filtrar por Categoría --")
                Session["filtroCat"] = ddlCategorias.SelectedValue.Trim();
            else
                Session["filtroCat"] = null;

            if (txtMinimoP.Text.Trim() != "")
                Session["filtroMinP"] = Convert.ToDecimal(txtMinimoP.Text);
            else
                Session["filtroMinP"] = (decimal)(-1);

            if (txtMaximoP.Text.Trim() != "")
                Session["filtroMaxP"] = Convert.ToDecimal(txtMaximoP.Text);
            else
                Session["filtroMaxP"] = (decimal)(-1);

            //if (txtMinimoS.Text.Trim() != "")
            //    Session["filtroMinS"] = Convert.ToInt32(txtMinimoS.Text);
            //else
            //    Session["filtroMinS"] = -1;

            //if (txtMaximoS.Text.Trim() != "")
            //    Session["filtroMaxS"] = Convert.ToInt32(txtMaximoS.Text);
            //else
            //    Session["filtroMaxS"] = -1;

            resetTxtFiltros();
            cargarGrid();
        }

        private void resetTxtFiltros()
        {
            txtMaximoP.Text = "";
            txtMinimoP.Text = "";
            ddlCategorias.SelectedIndex = 0;
            //txtMinimoS.Text = "";
            //txtMaximoS.Text = "";
        }

        private void resetFiltros()
        {
            Session["filtroNombre"] = null;
            Session["filtroCat"] = null;
            //Session["filtroActivo"] = true;
            Session["filtroMinP"] = (decimal)(-1);
            Session["filtroMaxP"] = (decimal)(-1);
            //Session["filtroMinS"] = -1;
            //Session["filtroMaxS"] = -1;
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

        protected void btnQuitarFiltros_Click(object sender, EventArgs e)
        {
            resetFiltros();
            cargarGrid();
        }
        // END FILTROS

        protected void lvArticulos_PagePropertiesChanging(object sender, PagePropertiesChangingEventArgs e)
        {
            DataPager dp = (DataPager)lvArticulos.FindControl("DataPager1");
            if (lvArticulos.Items.Count != dp.TotalRowCount)
            {
                dp.SetPageProperties(e.StartRowIndex, e.MaximumRows, false);
            }
            cargarGrid();
        }

        protected void btnSeleccionar_Command(object sender, CommandEventArgs e)
        {
            if (e.CommandName == "eventoSeleccionar")
            {
                if ((Usuario)Session["Usuario"] == null)
                    Server.Transfer("~/Principal.aspx");

                if (Session["CarritoCompras"] == null)
                    Session["CarritoCompras"] = crearCarritoCompras();

                Articulo art = new Articulo();
                art = negArt.get(e.CommandArgument.ToString());

                if (art.Stock == 0)
                {
                    lblMensaje.Text = "Artículo sin stock";
                    return;
                }


                if (art.IdVendedor == ((Usuario)Session["Usuario"]).Id)
                {
                    lblMensaje.Text = "No puede comprar artículos publicados por usted";
                    return;
                }

                if (!chequearAgregado((DataTable)Session["CarritoCompras"], art))
                {
                    agregarArticulo((DataTable)Session["CarritoCompras"], art);
                }
            }
        }

        public void agregarArticulo(DataTable dt, Articulo art)
        {
            DataRow dr = dt.NewRow();
            dr["ID Articulo"] = art.CodArticulo;
            dr["Imagen"] = art.ImagenUrl;
            dr["Articulo"] = art.Nombre;
            dr["Precio"] = art.Precio;
            dr["Cantidad"] = 1;

            dt.Rows.Add(dr);
        }

        public bool chequearAgregado(DataTable dataTable, Articulo art)
        {
       
            foreach (DataRow row in dataTable.Rows)
            {
                if (row["ID Articulo"].Equals(art.CodArticulo))
                {
                    int cantidad = (int)row["Cantidad"];
                    if (cantidad < art.Stock)
                    {
                        cantidad++;
                        row["Cantidad"] = cantidad;
                    }
                    else
                    {
                        ClientScript.RegisterClientScriptBlock(this.GetType(), "stock", "alert('Stock máximo agregado')", true);
                    }
                    return true;
                }
            }
            return false;
        }

        protected DataTable crearCarritoCompras()
        {
            DataTable dt = new DataTable();
            DataColumn columna = new DataColumn("ID Articulo", System.Type.GetType("System.String"));
            dt.Columns.Add(columna);
            columna = new DataColumn("Imagen", System.Type.GetType("System.String"));
            dt.Columns.Add(columna);
            columna = new DataColumn("Articulo", System.Type.GetType("System.String"));
            dt.Columns.Add(columna);
            columna = new DataColumn("Precio", System.Type.GetType("System.Decimal"));
            dt.Columns.Add(columna);
            columna = new DataColumn("Cantidad", System.Type.GetType("System.Int32"));
            dt.Columns.Add(columna);

            return dt;
        }

        protected void imgbtnArticulo_Command(object sender, CommandEventArgs e)
        {
            Articulo art = new Articulo();

            if (e.CommandName == "cmdverArticulo")
            {
                if ((Usuario)Session["Usuario"] == null)
                    Server.Transfer("~/Principal.aspx");

                Session["Articulo"] = e.CommandArgument.ToString();
                Response.Redirect("~/webFormsUSER/verArticulo.aspx");
            }
            else if (e.CommandName == "cmdVerUsuario")
            {
                Response.Redirect("~/webFormsUSER/verUsuario.aspx?user=" + e.CommandArgument.ToString());
            }
        }
    }
}
