<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="verDetalleVenta.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.webFormsUSER.verDetalle" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Detalle de venta</title>
    <link rel="stylesheet" type="text/css" href="/style.css"/>
    <style>
        main {
            max-width: 1400px;
            margin: auto;
        }

        .info {
            display: flex;
            justify-content: space-around;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <asp:HyperLink ID="hlImgHome" runat="server" NavigateUrl="~/Home.aspx">
                <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px" />
            </asp:HyperLink>
              <p>Detalle de Venta</p>
            <nav>
                <asp:HyperLink ID="hlHome" runat="server" NavigateUrl="~/Home.aspx">Home</asp:HyperLink>
                <asp:HyperLink ID="hlPerfil" runat="server" NavigateUrl="~/Principal.aspx">Iniciar Sesion</asp:HyperLink>
                <asp:HyperLink ID="hlSesion" runat="server" NavigateUrl="~/Registro.aspx">Registrarse</asp:HyperLink>
            </nav>
        </header>
        <main>
            <div class="info" style="padding-top: 2rem;">
                <asp:Label ID="lblTransaccion" runat="server" Text="Nro Transaccion: " Font-Bold="True" Font-Size="Large" ></asp:Label>
                <asp:Label ID="lblComprador" runat="server" Text="Comprador: " Font-Bold="True" Font-Size="Large" ></asp:Label>
                <asp:Label ID="lblFecha" runat="server" Text="Fecha: " Font-Bold="True" Font-Size="Large" ></asp:Label>
                <asp:Label ID="lblTotal" runat="server" Text="Total: " Font-Bold="True" Font-Size="Large" ></asp:Label>
            </div>
            <asp:GridView ID="gvDetalleVenta" runat="server" CssClass="datagrid" AllowPaging="True" AutoGenerateColumns="False" OnPageIndexChanging="gvDetalleVenta_PageIndexChanging" OnRowCommand="gvDetalleVenta_RowCommand">
                <AlternatingRowStyle CssClass="alter-rows" />
                <Columns>
                    <asp:TemplateField ShowHeader="False">
                        <ItemTemplate>
                            <asp:ImageButton ID="imgbtnArticulo" runat="server" Style="max-height: 100px" CommandName="verArticulo" CommandArgument='<%# Eval("ID_Articulo")%>' ImageUrl='<%# Eval("ImagenURL")%>'/>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Artículo">
                        <ItemTemplate>
                            <asp:Label ID="lblArticulo" runat="server" Text='<%# Eval("Nombre_Articulo") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Cantidad">
                        <ItemTemplate>
                            <asp:Label ID="lblCategoria" runat="server" Text='<%# Eval("Cantidad") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Precio">
                        <ItemTemplate>
                            <asp:Label ID="lblPrecio" runat="server" Text='<%# "$" + Eval("PU") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <HeaderStyle CssClass="header" />
                <PagerStyle CssClass="pager" />
                <RowStyle CssClass="rows" />
            </asp:GridView>
            <asp:HyperLink ID="hlVolver" runat="server" NavigateUrl="~/webFormsUSER/HistorialVentas.aspx">Volver</asp:HyperLink>
        </main>
    </form>
</body>
</html>
