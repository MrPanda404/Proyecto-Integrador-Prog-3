using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Entidades;
using Negocio;
using System.Data;

namespace GRUPO7_TPINTEGRADOR
{
    public partial class GestiónCategorias : System.Web.UI.Page
    {
        private NegocioCategoria negocioCategoria = new NegocioCategoria();
        protected void Page_Load(object sender, EventArgs e)
        {
            estaConectado();
            if (!IsPostBack)
            {
                resetFiltros();
                cargarGrid();
            }
        }

        public void estaConectado()
        {
            if (Session["Usuario"] != null)
            {
                Usuario usuario = (Usuario)Session["Usuario"];
                if (!usuario.Admin) Server.Transfer("~/webFormsUSER/HomeUSUARIO.aspx");

                if (!IsPostBack)
                {
                    hlPerfil.Text = usuario.User;
                    hlPerfil.NavigateUrl = "/MiCuenta.aspx";
                    hlSesion.Text = "Cerrar Session";
                    hlSesion.NavigateUrl = "/CerrarSesion.aspx";
                }

            }
            else
                Server.Transfer("/Principal.aspx");
        }

    
        public void cargarGrid()
        {
            string name = (string)Session["filtroNombre"];
            bool activo = (bool)Session["filtroActivo"];
            gvCategorias.DataSource = negocioCategoria.getTabla(name, activo);
            gvCategorias.DataBind();
        }

        protected void gridModificar(int fila)
        {
            // mod categoria
            Page.Validate("GrupoCategorias");
            if (Page.IsValid)
            {
                String s_IDCat = ((Label)gvCategorias.Rows[fila].FindControl("lbl_eit_ID")).Text;
                String s_NombreCat = ((TextBox)gvCategorias.Rows[fila].FindControl("txt_eit_Nombre")).Text;
                String s_DescripcionCat = ((TextBox)gvCategorias.Rows[fila].FindControl("txt_eit_Descripcion")).Text;
                bool s_Estado = ((CheckBox)gvCategorias.Rows[fila].FindControl("cb_eit_Estado")).Checked;

                Categoria cat = new Categoria();

                cat.IdCategoria = s_IDCat;
                cat.NombreCategoria = s_NombreCat;
                cat.Descripcion = s_DescripcionCat;
                cat.Estado = s_Estado;

                int nfilas = negocioCategoria.modificarCategoria(cat);
                
                if (nfilas != 1)
                {
                    lblErrorModificar.Text = "No se pudo modificar la categoría";
                }
                gvCategorias.EditIndex = -1;
            }

        }

        protected void gridEliminar(int fila)
        {
            // baja categoria
            string id = ((Label)gvCategorias.Rows[fila].FindControl("lbl_it_ID")).Text;

            if (!negocioCategoria.bajaCategoria(id))
            {
                lblErrorModificar.Text = "No se pudo eliminar la categoria";

            }
            gvCategorias.EditIndex = -1;
        }

        protected void btnAgregarCat_Click(object sender, EventArgs e)
        {
            Categoria cat = new Categoria();
            cat.NombreCategoria = txtNombreCatAgregar.Text;
            cat.Descripcion = txtDescCatAgregar.Text;
            int fcat = negocioCategoria.agregarCategoria(cat);
            if (fcat == -1)
            {
                lblErrorAgregarCat.Text = "El nombre de la categoria ya fue ingresado";
            }
            else
            {
                Server.Transfer("~/webFormsADMIN/GestiónCategorias.aspx");
            }
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            if (txtCategoria.Text.Trim() != "")
            {
                Session["filtroNombre"] = txtCategoria.Text.Trim();
            }
            txtCategoria.Text = "";
            cargarGrid();
        }

        protected void resetFiltros()
        {
            Session["filtroNombre"] = null;
            Session["filtroActivo"] = true;
        }


        protected void gvCategorias_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvCategorias.PageIndex = e.NewPageIndex;
            gvCategorias.EditIndex = -1;
            cargarGrid();
        }

        protected void gvCategorias_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int fila = Convert.ToInt32(e.CommandArgument);
            string comando = e.CommandName;
            if (comando == "Eliminar")
            {
                gridEliminar(fila);
            }
            else if (comando == "Modificar")
            {
                gvCategorias.EditIndex = fila;
            }
            else if (comando == "Aceptar")
            {
                gridModificar(fila);
            }
            else if (comando == "Cancelar")
            {
                gvCategorias.EditIndex = -1;
            }
            cargarGrid();
        }

        protected void btnQuitarFiltros_Click(object sender, EventArgs e)
        {
            Session["filtroNombre"] = null;
            cargarGrid();
        }

        protected void btnActivos_Click(object sender, EventArgs e)
        {
            if ((bool)Session["filtroActivo"])
            {
                btnActivos.Text = "Mostrar activos";
                Session["filtroActivo"] = false;
            }
            else
            {
                btnActivos.Text = "Mostrar dados de baja";
                Session["filtroActivo"] = true;
            }
            cargarGrid();
        }
    }
}