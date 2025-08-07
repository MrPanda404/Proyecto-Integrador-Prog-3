using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Entidades;
using Negocio;

namespace GRUPO7_TPINTEGRADOR
{
    public partial class GestionUsuarios : System.Web.UI.Page
    {
        private NegocioUsuario negocioUser = new NegocioUsuario();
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
            bool admin = (bool)Session["filtroAdmin"];
            bool activo = (bool)Session["filtroActivo"];
            gvUsuarios.DataSource = negocioUser.getTabla(name, activo, admin);
            gvUsuarios.DataBind();
        }

        protected void gvUsuarios_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvUsuarios.PageIndex = e.NewPageIndex;
            gvUsuarios.EditIndex = -1;
            cargarGrid();
        }

        protected void gridModificar(int fila)
        {
            Page.Validate("GrupoEdit");
            if (Page.IsValid)
            {
                Usuario user = new Usuario();
                user.Id = ((Label)gvUsuarios.Rows[fila].FindControl("lblIdUsuario")).Text.Trim();
                user.User = ((TextBox)gvUsuarios.Rows[fila].FindControl("txtNombre")).Text.Trim();
                user.Mail = ((TextBox)gvUsuarios.Rows[fila].FindControl("txtCorreo")).Text.Trim();
                user.Pw = BCrypt.Net.BCrypt.EnhancedHashPassword(((TextBox)gvUsuarios.Rows[fila].FindControl("txtPassword")).Text);
                user.Direccion = ((TextBox)gvUsuarios.Rows[fila].FindControl("txtDireccion")).Text.Trim();
                user.Telefono = ((TextBox)gvUsuarios.Rows[fila].FindControl("txtTelefono")).Text.Trim();
                user.Admin = ((CheckBox)gvUsuarios.Rows[fila].FindControl("ckAdmin")).Checked;
                user.Activo = ((CheckBox)gvUsuarios.Rows[fila].FindControl("ckActivo")).Checked;
                int mod = negocioUser.modificarUsuario(user);

                if (mod == 1)
                {
                    lblMensaje.Text = "El usuario se modificó correctamente.";
                    gvUsuarios.EditIndex = -1;
                }
                else if (mod == -1)
                    lblMensaje.Text = "Ese mail ya está en uso.";
                else if (mod == -2)
                    lblMensaje.Text = "Ese nombre de usuario ya está en uso.";
                else if (mod == -3)
                    lblMensaje.Text = "Ese nombre de usuario y mail ya están en uso.";
                else
                {
                    lblMensaje.Text = "No se pudo actualizar el registro.";
                    gvUsuarios.EditIndex = -1;
                }
            }
        }

        protected void gridEliminar(int fila)
        {
            string id = ((Label)gvUsuarios.Rows[fila].FindControl("lblIdUsuario")).Text;
            bool baja = negocioUser.bajaUsuario(id);
            if (baja)
                lblMensaje.Text = "El usuario fue dado de baja correctamente.";
            else
                lblMensaje.Text = "No se pudo dar de baja el usuario.";

            gvUsuarios.EditIndex = -1;
        }

        protected void gvUsuarios_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int fila = Convert.ToInt32(e.CommandArgument);
            string comando = e.CommandName;
            if (comando == "Eliminar")
            {
                gridEliminar(fila);
            }
            else if (comando == "Modificar")
            {
                gvUsuarios.EditIndex = fila;
            }
            else if (comando == "Aceptar")
            {
                gridModificar(fila);
            }
            else if (comando == "Cancelar")
            {
                gvUsuarios.EditIndex = -1;
            }
            cargarGrid();
        }

        /*  FILTROS */
        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            if (txtUsuario.Text.Trim() != "")
            {
                Session["filtroNombre"] = txtUsuario.Text.Trim();
                cargarGrid();
            }
            txtUsuario.Text = "";
        }

        protected void resetFiltros()
        {
            Session["filtroAdmin"] = false;
            Session["filtroActivo"] = true;
        }

        protected void btnQuitarFiltro_Click(object sender, EventArgs e)
        {
            ckAdmins.Checked = false;
            ckUsuariosBaja.Checked = false;
            resetFiltros();
            cargarGrid();
        }

        protected void ckUsuariosBaja_CheckedChanged(object sender, EventArgs e)
        {
            if (ckUsuariosBaja.Checked)
                Session["filtroActivo"] = false;
            else
                Session["filtroActivo"] = true;
        }

        protected void ckAdmins_CheckedChanged(object sender, EventArgs e)
        {
            if (ckAdmins.Checked)
                Session["filtroAdmin"] = true;
            else
                Session["filtroAdmin"] = false;
        }

        protected void btnMostrarTodos_Click(object sender, EventArgs e)
        {
            Session["filtroNombre"] = null;
            cargarGrid();
        }

        protected void btnAplicarFiltros_Click(object sender, EventArgs e)
        {
            cargarGrid();
        }
        /* END FILTROS */

    }
}