using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Entidades;
using Negocio;
using System.Globalization;

namespace GRUPO7_TPINTEGRADOR
{
    public partial class HomeADMIN : System.Web.UI.Page
    {

        private NegocioArticulo negocioArticulos = new NegocioArticulo();
        protected void Page_Load(object sender, EventArgs e)
        {
            estaConectado();
            if (!IsPostBack)
            {
                resetFiltros();
                cargarGrid();
                cargarDdlCat();
            }
        }

        public void estaConectado()
        {
            if (Session["Usuario"] != null)
            {
                Usuario usuario = (Usuario)Session["Usuario"];
                if (!usuario.Admin) Server.Transfer("~/webFormsUSER/HomeUSUARIO.aspx");

                hlPerfil.Text = usuario.User;
                hlPerfil.NavigateUrl = "/MiCuenta.aspx";
                hlSesion.Text = "Cerrar Session";
                hlSesion.NavigateUrl = "/CerrarSesion.aspx";
            }
            else
                Server.Transfer("/Principal.aspx");
        }

        public void cargarGrid()
        {
            string nombre = (string)Session["filtroNombre"];
            string idCategoria = (string)Session["filtroCat"];
            bool activo = (bool)Session["filtroActivo"];
            decimal minPrecio = Convert.ToDecimal(Session["filtroMinP"].ToString());
            decimal maxPrecio = Convert.ToDecimal(Session["filtroMaxP"].ToString());
            int minStock = (int)Session["filtroMinS"];
            int maxStock = (int)Session["filtroMaxS"];
            gvArticulos.DataSource = negocioArticulos.getTabla(nombre, idCategoria, activo, minPrecio, maxPrecio, minStock, maxStock);
            gvArticulos.DataBind();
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

        protected void gridModificar(int fila)
        {
            Page.Validate("GrupoEdit");
            if (Page.IsValid)
            {
                Articulo art = new Articulo();
                art.CodArticulo = ((Label)gvArticulos.Rows[fila].FindControl("lbl_eit_id")).Text;
                art.Nombre = ((TextBox)gvArticulos.Rows[fila].FindControl("txt_eit_nombre")).Text;
                art.Descripcion = ((TextBox)gvArticulos.Rows[fila].FindControl("txt_eit_descripcion")).Text;
                // Set objeto categoria
                Categoria cat = new Categoria();
                cat.IdCategoria = ((DropDownList)gvArticulos.Rows[fila].FindControl("ddl_eit_categoria")).SelectedValue;
                art.Categoria = cat;

                art.Stock = Convert.ToInt32(((TextBox)gvArticulos.Rows[fila].FindControl("txt_eit_stock")).Text);

                CultureInfo systemCulture = CultureInfo.CurrentCulture;
                string nuevoPrecio = ((TextBox)gvArticulos.Rows[fila].FindControl("txt_eit_preciou")).Text;
                if (nuevoPrecio.Contains("."))
                {
                    string nuevoPrecioConComa = nuevoPrecio.Replace(".", ",");
                    if (decimal.TryParse(nuevoPrecioConComa, NumberStyles.Currency, systemCulture, out decimal precio)) art.Precio = precio;
                    else gvArticulos.EditIndex = -1;

                }
                else
                {
                    if (decimal.TryParse(nuevoPrecio, NumberStyles.Currency, systemCulture, out decimal precio)) art.Precio = precio;
                    else gvArticulos.EditIndex = -1;
                }

                art.IdVendedor = ((Label)gvArticulos.Rows[fila].FindControl("lbl_eit_idvendedor")).Text;
                art.Estado = ((CheckBox)gvArticulos.Rows[fila].FindControl("chb_eit_estado")).Checked;
                int mod = negocioArticulos.modificarArticulo(art);

                if (mod == 1)
                {
                    lblMensaje.Text = "El Articulo se modificó correctamente";
                    gvArticulos.EditIndex = -1;
                }
                else
                {
                    lblMensaje.Text = "No se pudo actualizar el registro.";
                    gvArticulos.EditIndex = -1;
                }

                gvArticulos.EditIndex = -1;
            }
        }

        protected void gridEliminar(int fila)
        {
            string id = ((Label)gvArticulos.Rows[fila].FindControl("lbl_it_id")).Text;
            negocioArticulos.bajaArticulo(id);
            gvArticulos.EditIndex = -1;
        }

        protected void gvArticulos_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvArticulos.PageIndex = e.NewPageIndex;
            cargarGrid();
        }

        protected void gvArticulos_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                DropDownList ddl = (DropDownList)e.Row.FindControl("ddl_eit_categoria");
                if (ddl != null)
                {
                    string idCategoria = (DataBinder.Eval(e.Row.DataItem, "[ID Categoría]")).ToString();

                    NegocioCategoria nc = new NegocioCategoria();
                    ddl.DataSource = nc.getTabla();
                    ddl.DataTextField = "Nombre";
                    ddl.DataValueField = "ID_Categoria";
                    ddl.DataBind();

                    ddl.SelectedValue = idCategoria;
                }
            }
        }

        // FILTROS
        protected void btnAplicarFiltros_Click(object sender, EventArgs e)
        {
            Page.Validate("Filtros");
            if (!Page.IsValid) return;

            if (chbBaja.Checked)
                Session["filtroActivo"] = false;
            else
                Session["filtroActivo"] = true;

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

            if (txtMinimoS.Text.Trim() != "")
                Session["filtroMinS"] = Convert.ToInt32(txtMinimoS.Text);
            else
                Session["filtroMinS"] = -1;

            if (txtMaximoS.Text.Trim() != "")
                Session["filtroMaxS"] = Convert.ToInt32(txtMaximoS.Text);
            else
                Session["filtroMaxS"] = -1;

            resetTxtFiltros();
            cargarGrid();
        }

        private void resetTxtFiltros()
        {
            txtMaximoP.Text = "";
            txtMinimoP.Text = "";
            txtMinimoS.Text = "";
            txtMaximoS.Text = "";
            ddlCategorias.SelectedIndex = 0;
        }

        private void resetFiltros()
        {
            Session["filtroNombre"] = null;
            Session["filtroCat"] = null;
            Session["filtroActivo"] = true;
            Session["filtroMinP"] = (decimal)(-1);
            Session["filtroMaxP"] = (decimal)(-1);
            Session["filtroMinS"] = -1;
            Session["filtroMaxS"] = -1;
        }

        protected void btnMostrarTodos_Click(object sender, EventArgs e)
        {
            Session["filtroNombre"] = null;
            cargarGrid();
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            if (txtBusqueda.Text.Trim() != "")
                Session["filtroNombre"] = txtBusqueda.Text.Trim();
            else
                Session["filtroNombre"] = null;

            txtBusqueda.Text = "";
            cargarGrid();
        }

        protected void btnQuitarFiltros_Click(object sender, EventArgs e)
        {
            resetFiltros();
            chbBaja.Checked = false;
            cargarGrid();
        }
        // END FILTROS

        protected void gvArticulos_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int fila = Convert.ToInt32(e.CommandArgument);
            string comando = e.CommandName;
            if (comando == "Eliminar")
            {
                gridEliminar(fila);
            }
            else if (comando == "Modificar")
            {
                gvArticulos.EditIndex = fila;
            }
            else if (comando == "Aceptar")
            {
                gridModificar(fila);
            }
            else if (comando == "Cancelar")
            {
                gvArticulos.EditIndex = -1;
            }
            cargarGrid();
        }

        protected void gvArticulos_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}