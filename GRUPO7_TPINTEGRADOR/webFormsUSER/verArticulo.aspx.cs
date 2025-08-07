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
    public partial class verArticulo : System.Web.UI.Page
    {
        NegocioArticulo negart = new NegocioArticulo();

        protected void Page_Load(object sender, EventArgs e)
        {
            estaConectado();
            if (!IsPostBack)
            {
                cargarArticulo();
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

        void cargarArticulo()
        {
            if (Session["Articulo"] != null)
            {
                Articulo art = new Articulo();
                art = negart.get(Session["Articulo"].ToString());
                imgArticulo.ImageUrl = art.ImagenUrl;
                lblDescripción.Text = art.Descripcion;
                lblPrecio.Text = art.Precio.ToString();
                lblCategoria.Text = art.Categoria.NombreCategoria;
                lblnombreEmpresa.Text = art.Nombre;
                Page.Title += art.Nombre;
                lblnombreArticulo.Text = art.Nombre;
                lblVendedor.Text = getVendedor(art.IdVendedor).User;
                cargarSimilares(art.Categoria.IdCategoria,art.CodArticulo);
            }
        }

        Usuario getVendedor(string id)
        {
            Usuario vendedor = new Usuario();
            NegocioUsuario neg = new NegocioUsuario();
            vendedor = neg.getXid(id);
            return vendedor;
        }

        void cargarSimilares(string cat,string art)
        {
            lvSimilares.DataSource = negart.getTablaporCategoria(cat,art);
            lvSimilares.DataBind();
        }


        protected void imgbtnArticuloSimilar_Command(object sender, CommandEventArgs e)
        {
            Articulo art = new Articulo();

            if (e.CommandName == "cmdverArticuloSimilar")
            {
                if ((Usuario)Session["Usuario"] == null)
                    Server.Transfer("~/Principal.aspx");

                art.CodArticulo = e.CommandArgument.ToString();

                Session["Articulo"] = art.CodArticulo;
                Response.Redirect("~/webFormsUSER/verArticulo.aspx");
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

        protected void btnagregarArticulo_Click(object sender, EventArgs e)
        {

            if ((Usuario)Session["Usuario"] == null)
                Server.Transfer("~/Principal.aspx");

            if (Session["CarritoCompras"] == null)
                Session["CarritoCompras"] = crearCarritoCompras();

            Articulo art = new Articulo();
            art = negart.get(Session["Articulo"].ToString());

            if (art.Stock == 0)
            {
                ClientScript.RegisterClientScriptBlock(this.GetType(), "stock", "alert('Artículo sin stock')", true);
                return;
            }


            if (art.IdVendedor == ((Usuario)Session["Usuario"]).Id)
            {
                ClientScript.RegisterClientScriptBlock(this.GetType(), "alert", "alert('No puede comprar artículos publicados por usted')", true);
                return;
            }

            if (!chequearAgregado((DataTable)Session["CarritoCompras"], art))
            {
                agregarArticulo((DataTable)Session["CarritoCompras"], art);
            }
        }

        protected void lblVendedor_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/webFormsUSER/verUsuario.aspx?user=" + lblVendedor.Text);
        }
    }
}
