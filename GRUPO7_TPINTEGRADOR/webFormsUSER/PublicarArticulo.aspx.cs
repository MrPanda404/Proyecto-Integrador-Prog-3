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
    public partial class PublicarArticulo : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            estaConectado();
            if (!IsPostBack)
            {
                CargarCategorias();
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
        }

        protected void CargarCategorias()
        {
            NegocioCategoria nc = new NegocioCategoria();
            ddlCategorias.DataSource = nc.getTabla();
            ddlCategorias.DataTextField = "Nombre";
            ddlCategorias.DataValueField = "ID_Categoria";
            ddlCategorias.DataBind();
            ddlCategorias.Items.Insert(0, "-- Seleccionar Categoría --");
        }

        protected void btnPublicar_Click(object sender, EventArgs e)
        {
            Page.Validate();
            if (!Page.IsValid) return;

            Usuario user = (Usuario)Session["Usuario"];
            Articulo art = new Articulo();

            art.ImagenUrl = SubirImagen(user.Id);
            if (art.ImagenUrl == "") return;

            art.IdVendedor = user.Id;
            art.Nombre = txtNombre.Text.Trim();
            art.Descripcion = txtDescripcion.Text.Trim();
            art.Precio = Convert.ToDecimal(txtPrecio.Text);
            art.Stock = Convert.ToInt32(txtStock.Text);

            Categoria cat = new Categoria();
            cat.IdCategoria = ddlCategorias.SelectedValue;
            art.Categoria = cat;

            NegocioArticulo nart = new NegocioArticulo();
            int agregado = nart.agregarArticulo(art);
            if (agregado == 1)
                lblMensaje.Text = "Artículo publicado.";
            else if (agregado == -1)
                lblMensaje.Text = "Artículo ya ingresado.";
            else
                lblMensaje.Text = "No se pudo agregar el artículo.";

            clearInputs();
        }

        protected string SubirImagen(string userid)
        {
            string rutaImagen = "";
            if (fuImagenArticulo.PostedFile != null && fuImagenArticulo.PostedFile.FileName != "")
            {
                string imageName = fuImagenArticulo.PostedFile.FileName;
                string extension = imageName.Substring(imageName.LastIndexOf('.'));

                if (extension == ".jpg" || extension == ".jpeg" || extension == ".png")
                {
                    imageName = userid + DateTime.Now.ToString("yyyyMMddHHmmss") + extension;

                    rutaImagen = Server.MapPath("~/images/") + imageName;
                    fuImagenArticulo.SaveAs(rutaImagen);
                    rutaImagen = "~/images/" + imageName;
                }
                else
                    lblMensaje.Text = "Extensión de imágen no soportada.";
            }
            else
                lblMensaje.Text = "Debe subir una imágen.";

            return rutaImagen;
        }

        protected void clearInputs()
        {
            ddlCategorias.SelectedIndex = 0;
            txtDescripcion.Text = "";
            txtPrecio.Text = "";
            txtStock.Text = "";
            txtNombre.Text = "";
            // fuImagenArticulo
        }
    }
}