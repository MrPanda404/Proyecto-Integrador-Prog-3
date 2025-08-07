<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CompraActual.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.webFormsUSER.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Compra Actual</title>
    <link rel="preload" as="script" href="../confirm.js" />
    <link rel="stylesheet" type="text/css" href="/style.css"/>
    <style>
        main {
            max-width: 1400px;
            margin: auto;
            min-height: 95vh;
            padding: 2rem;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <asp:HyperLink ID="hlImgHome" runat="server" NavigateUrl="~/Home.aspx">
                <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px" />
            </asp:HyperLink>
              <p>Compra actual</p>
            <nav>
                <asp:HyperLink ID="hlHome" runat="server" NavigateUrl="~/Home.aspx">Home</asp:HyperLink>
                <asp:HyperLink ID="hlPerfil" runat="server" NavigateUrl="~/Principal.aspx">Iniciar Sesion</asp:HyperLink>
                <asp:HyperLink ID="hlSesion" runat="server" NavigateUrl="~/Registro.aspx">Registrarse</asp:HyperLink>
            </nav>
        </header>
        <main>
            <div class="botones">
                <h3>Ordenar por:</h3>
                <asp:Button ID="btnMayorPrecio" runat="server" Text="Mayor precio" Width="143px" OnClick="btnMayorPrecio_Click" />
                <asp:Button ID="btnMenorPrecio" runat="server" Text="Menor Precio" Width="141px" OnClick="btnMenorPrecio_Click" />
            </div>
        <asp:GridView ID="gvCompraActual" runat="server" AutoGenerateColumns="False" CssClass="datagrid" EmptyDataText="No hay productos añadidos." OnRowCommand="gvCompraActual_RowCommand" AllowPaging="True" OnPageIndexChanging="gvCompraActual_PageIndexChanging" ShowHeaderWhenEmpty="True" PageSize="6">
            <AlternatingRowStyle CssClass="alter-rows" />
            <Columns>
                <asp:TemplateField ShowHeader="False">
                    <ItemTemplate>
                        <asp:ImageButton ID="imgbtnArticulo" runat="server" Style="max-height: 100px" CommandName="verArticulo" CommandArgument='<%# Eval("ID Articulo")%>' ImageUrl='<%# Eval("Imagen")%>' />
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Articulo">
                    <ItemTemplate>
                        <asp:Label ID="lblNombreArt" runat="server" Text='<%# Eval("Articulo") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Precio">
                        <ItemTemplate>
                        <asp:Label ID="lblPrecio" runat="server" Text='<%# Eval("Precio") %>'></asp:Label>
                        </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Cantidad">
                        <ItemTemplate>
                        <asp:Label ID="lblCantidad" runat="server" Text='<%# Eval("Cantidad") %>'></asp:Label>
                        </ItemTemplate>
                </asp:TemplateField>
                <asp:ButtonField Text="Eliminar" CommandName="Eliminar" />
            </Columns>
            <HeaderStyle CssClass="header" />
            <PagerStyle CssClass="pager" />
            <RowStyle CssClass="rows" />
        </asp:GridView>
        <asp:Label ID="lblMensaje" runat="server" Style="text-align: center;"></asp:Label>
            <div class="botones">
                <asp:Button ID="btnLimpiar" runat="server" Text="Limpiar Lista" Width="142px" OnClick="btnLimpiar_Click" OnClientClick="return confirmarLimpiar()" />
                <asp:Button ID="btnCompra" runat="server" Text="Realizar Compra" OnClick="btnCompra_Click" OnClientClick="return confirmarCompra()" />
            </div>
        </main>
    </form>
    <script src="../confirm.js"></script>
</body> </html>
