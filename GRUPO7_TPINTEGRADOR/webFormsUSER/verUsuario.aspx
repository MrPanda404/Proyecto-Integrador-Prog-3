<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="verUsuario.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.webFormsUSER.verUsuario" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Usuario: </title>
    <link rel="stylesheet" type="text/css" href="/style.css" />
    <style>
        main {
            max-width: 1400px;
            margin: auto;
        }

        ul {
            list-style: none;
        }

        .barra-busqueda {
            margin: auto;
            max-width: 750px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <asp:HyperLink ID="hlImgHome" runat="server" NavigateUrl="~/Home.aspx">
                <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px" />
            </asp:HyperLink>
            <p>Home</p>
            <nav>
                <asp:HyperLink ID="hlHome" runat="server" NavigateUrl="~/Home.aspx">Home</asp:HyperLink>
                <asp:HyperLink ID="hlPerfil" runat="server" NavigateUrl="~/Principal.aspx">Iniciar Sesion</asp:HyperLink>
                <asp:HyperLink ID="hlSesion" runat="server" NavigateUrl="~/Registro.aspx">Registrarse</asp:HyperLink>
            </nav>
        </header>
        <main>
            <h3>Información:</h3>
            <ul>
                <li>
                    <asp:Label ID="lblNombre" runat="server" Font-Size="Large"></asp:Label></li>
                <li>
                    <asp:Label ID="lblCorreo" runat="server" Font-Size="Large"></asp:Label>
                </li>
                <li>
                    <asp:Label ID="lblTelefono" runat="server" Font-Size="Large"></asp:Label>
                </li>
            </ul>
            <h3>Publicaciones:</h3>
            <div class="barra-busqueda">
                <asp:TextBox ID="txtBuscar" runat="server" Width="503px" CssClass="auto-style21"></asp:TextBox>
                <asp:Button ID="btnBuscar" runat="server" Text="Buscar" Width="114px" OnClick="btnBuscar_Click" />
                <asp:Button ID="btnMostrarTodos" runat="server" Text="Mostrar Todos" Width="114px" OnClick="btnMostrarTodos_Click" />
            </div>
            <asp:GridView ID="gvPublicaciones" runat="server" CssClass="datagrid" EmptyDataText="No tiene publicaciones" AllowPaging="True" AutoGenerateColumns="False" OnPageIndexChanging="gvPublicaciones_PageIndexChanging" PageSize="8" OnRowCommand="gvPublicaciones_RowCommand" ShowHeaderWhenEmpty="True">
                <AlternatingRowStyle CssClass="alter-rows" />
                <Columns>
                    <asp:TemplateField ShowHeader="False">
                        <ItemTemplate>
                            <asp:Image ID="imgArticulo" runat="server" ImageUrl='<%# Eval("ImagenURL") %>' Style="max-height: 100px;"/>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Artículo">
                        <ItemTemplate>
                            <asp:Label ID="lblArticulo" runat="server" Text='<%# Eval("Nombre") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Categoría">
                        <ItemTemplate>
                            <asp:Label ID="lblCategoria" runat="server" Text='<%# Eval("Categoria") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Precio">
                        <ItemTemplate>
                            <asp:Label ID="lblPrecio" runat="server" Text='<%# Eval("Precio") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField ShowHeader="False">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnVerArticulo" runat="server" CommandArgument='<%# Eval("ID") %>' CommandName="cmdVerArticulo" CssClass="button" Style="text-decoration: none;">Ver Artículo</asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataRowStyle CssClass="rows" />
                <HeaderStyle CssClass="header" />
                <PagerStyle CssClass="pager" />
                <RowStyle CssClass="rows" />
            </asp:GridView>
        </main>

    </form>
</body>
</html>
