using Entidades;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;
using System.Globalization;

namespace GRUPO7_TPINTEGRADOR.webFormsUSER
{

    public partial class MisPublicaciones : System.Web.UI.Page
    {
        NegocioArticulo negArt = new NegocioArticulo();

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
                if (!IsPostBack)
                {
                    hlPerfil.Text = usuario.User;
                    hlPerfil.NavigateUrl = "/MiCuenta.aspx";
                    hlSesion.Text = "Cerrar Session";
                    hlSesion.NavigateUrl = "/CerrarSesion.aspx";
                }
            }
        }

        void cargarGrid()
        {
            if (Session["Usuario"] != null)
            {
                string nombre = (string)Session["filtroNombre"];
                string idCategoria = (string)Session["filtroCat"];
                decimal minPrecio = Convert.ToDecimal(Session["filtroMinP"].ToString());
                decimal maxPrecio = Convert.ToDecimal(Session["filtroMaxP"].ToString());
                int minStock = (int)Session["filtroMinS"];
                int maxStock = (int)Session["filtroMaxS"];
                Usuario usuario = (Usuario)Session["Usuario"];
                gvMisPublicaciones.DataSource = negArt.getTablaporUsuario(usuario.Id, nombre, idCategoria, minPrecio, maxPrecio, minStock, maxStock);
                gvMisPublicaciones.DataBind();
                gvPocoStock.DataSource = negArt.getArticulosConPocoStock(usuario.Id);
                gvPocoStock.DataBind();
            }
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
        

        protected void gridEliminar(int fila)
        {
            Articulo art = new Articulo();
            art.CodArticulo = ((Label)gvMisPublicaciones.Rows[fila].FindControl("lbl_it_id")).Text; ;

            if (negArt.bajaArticulo(art.CodArticulo))
            {
                lblAviso.Text = "Baja de Artículo Exitosa.";
            }
            else lblAviso.Text = "No se pudo realizar la baja.";
        }

        protected void gridModificar(int fila)
        {
            Usuario usuario = (Usuario)Session["Usuario"];
            Articulo art = new Articulo();
            art.CodArticulo = ((Label)gvMisPublicaciones.Rows[fila].FindControl("lbl_eit_id")).Text;
            art.IdVendedor = usuario.Id;
            art.Nombre = ((TextBox)gvMisPublicaciones.Rows[fila].FindControl("txt_eit_nombre")).Text;
            art.Descripcion = ((TextBox)gvMisPublicaciones.Rows[fila].FindControl("txt_eit_descripcion")).Text;

            CultureInfo systemCulture = CultureInfo.CurrentCulture;
            string nuevoPrecio = ((TextBox)gvMisPublicaciones.Rows[fila].FindControl("txt_eit_preciou")).Text;
            if (nuevoPrecio.Contains("."))
            {
                string nuevoPrecioConComa = nuevoPrecio.Replace(".", ",");
                if (decimal.TryParse(nuevoPrecioConComa, NumberStyles.Currency, systemCulture, out decimal precio))art.Precio = precio;
                else gvMisPublicaciones.EditIndex = -1;
                
            }
            else
            {
                if (decimal.TryParse(nuevoPrecio, NumberStyles.Currency, systemCulture, out decimal precio))art.Precio = precio;
                else gvMisPublicaciones.EditIndex = -1;
            }
            
            Categoria cat = new Categoria();
            cat.IdCategoria = ((DropDownList)gvMisPublicaciones.Rows[fila].FindControl("ddl_eit_categoria")).SelectedValue;
            art.Categoria = cat;
            art.Stock = Convert.ToInt32(((TextBox)gvMisPublicaciones.Rows[fila].FindControl("txt_eit_stock")).Text);
            art.Estado = ((CheckBox)gvMisPublicaciones.Rows[fila].FindControl("chb_eit_estado")).Checked;
            int modifica = negArt.modificarArticulo(art);

            if (modifica == 1)
            {
                lblAviso.Text = "El Artículo se modificó Correctamente.";
                gvMisPublicaciones.EditIndex = -1;
            }
            else
            {
                lblAviso.Text = "No se pudo actualizar el registro.";
                gvMisPublicaciones.EditIndex = -1;
            }
            gvMisPublicaciones.EditIndex = -1;
        }
        protected void gvMisPublicaciones_RowDataBound(object sender, GridViewRowEventArgs e)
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
            Session["filtroMinP"] = (decimal)(-1);
            Session["filtroMaxP"] = (decimal)(-1);
            Session["filtroMinS"] = -1;
            Session["filtroMaxS"] = -1;
        }
        protected void btnAplicarFiltros_Click(object sender, EventArgs e)
        {
            Page.Validate("Filtros");
            if (!Page.IsValid) return;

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

        protected void btnQuitarFiltros_Click(object sender, EventArgs e)
        {
            resetFiltros();
            resetTxtFiltros();
            cargarGrid();
        }

        protected void BtnBuscar_Click(object sender, EventArgs e)
        {
            if (txtBuscar.Text.Trim() != "")
                Session["filtroNombre"] = txtBuscar.Text.Trim();
            else
                Session["filtroNombre"] = null;

            txtBuscar.Text = "";
            cargarGrid();
        }

        protected void btnMostrarTodos_Click(object sender, EventArgs e)
        {
            Session["filtroNombre"] = null;
            cargarGrid();
        }
        // END FILTROS

        protected void gvMisPublicaciones_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvMisPublicaciones.PageIndex = e.NewPageIndex;
            cargarGrid();
        }
        protected void gvMisPublicaciones_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int fila = Convert.ToInt32(e.CommandArgument);
            string comando = e.CommandName;
            if (comando == "Eliminar")
            {
                gridEliminar(fila);
            }
            else if (comando == "Modificar")
            {
                gvMisPublicaciones.EditIndex = fila;
            }
            else if (comando == "Aceptar")
            {
                gridModificar(fila);
            }
            else if (comando == "Cancelar")
            {
                gvMisPublicaciones .EditIndex = -1;
            }
            cargarGrid();
        }

    }
}
