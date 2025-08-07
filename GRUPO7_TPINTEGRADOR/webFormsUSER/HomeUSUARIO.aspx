<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HomeUSUARIO.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.WebForm2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Home</title>
    <link rel="stylesheet" type="text/css" href="/style.css" />
</head>
<body>
    <form id="formHomeUsuario" runat="server">
        <header>
            <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px" />
            <p>Home</p>
            <nav>
                <asp:HyperLink ID="hlPerfil" runat="server" NavigateUrl="~/Principal.aspx">Iniciar Sesion</asp:HyperLink>
                <asp:HyperLink ID="hlSesion" runat="server" NavigateUrl="~/Registro.aspx">Registrarse</asp:HyperLink>
            </nav>
        </header>
        <div class="container">
            <div class="menu-izquierda">
            <h2>Links</h2>
                <ul class="menu-gestiones">
                    <li><asp:HyperLink ID="hlHistorialCompras" runat="server" NavigateUrl="~/webFormsUSER/HistorialCompras.aspx">Historial Compras</asp:HyperLink></li>
                    <li><asp:HyperLink ID="hlHistorialVentas" runat="server" NavigateUrl="~/webFormsUSER/HistorialVentas.aspx">Historial Ventas</asp:HyperLink></li>
                    <li><asp:HyperLink ID="hlPublicarArticulo" runat="server" NavigateUrl="~/webFormsUSER/PublicarArticulo.aspx">Publicar Articulo</asp:HyperLink></li>
                    <li><asp:HyperLink ID="hlCompraActual" runat="server" NavigateUrl="~/webFormsUSER/CompraActual.aspx">Carrito de Compras</asp:HyperLink></li>
                    <li><asp:HyperLink ID="hlmisPublicaciones" runat="server" NavigateUrl="~/webFormsUSER/MisPublicaciones.aspx">Mis publicaciones</asp:HyperLink></li>
                </ul>
                <h2>Filtros</h2>
                <ul class="menu-filtros">
                    <li>
                        Mostrar por Categoría:
                        <asp:DropDownList ID="ddlCategorias" runat="server" DataTextField="&quot;Nombre&quot;"></asp:DropDownList>
                    </li>
                    <li>
                        <p>Precio: </p>
                        <asp:TextBox ID="txtMinimoP" runat="server" placeholder="Mínimo"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revMinP" runat="server" ControlToValidate="txtMinimoP" ValidationExpression="^\d+$" ValidationGroup="Filtros">Debe de ser un valor numerico válido</asp:RegularExpressionValidator>
                        <asp:TextBox ID="txtMaximoP" runat="server" placeholder="Máximo"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revMaxP" runat="server" ControlToValidate="txtMaximoP" ValidationExpression="^\d+$" ValidationGroup="Filtros">Debe de ser un valor numerico válido</asp:RegularExpressionValidator>
                    </li>
                    <li>
                        <asp:Button ID="btnAplicarFiltros" runat="server" OnClick="btnAplicarFiltros_Click" Text="Aplicar Filtros" ValidationGroup="Filtros" />
                        <asp:Button ID="btnQuitarFiltros" runat="server" Text="Quitar Filtros" OnClick="btnQuitarFiltros_Click" />
                    </li>
                </ul>
            </div>
            <main class="contenido-principal">
                <div class="barra-busqueda">
                    <asp:TextBox ID="txtBuscar" runat="server" Width="503px" CssClass="auto-style21"></asp:TextBox>
                    <asp:Button ID="btnBuscar" runat="server" Text="Buscar" Width="114px" OnClick="btnBuscar_Click" />
                    <asp:Button ID="btnMostrarTodos" runat="server" Text="Mostrar Todos" Width="114px" OnClick="btnMostrarTodos_Click" />
                </div>
                <asp:Label ID="lblMensaje" runat="server" Text="" />
                <asp:ListView ID="lvArticulos" runat="server" DataKeyNames="ID" GroupItemCount="4" OnPagePropertiesChanging="lvArticulos_PagePropertiesChanging">
                    <EmptyDataTemplate>
                        <table runat="server" style="background-color: #FFFFFF; border-collapse: collapse; border-color: #999999; border-style: none; border-width: 1px;">
                            <tr>
                                <td>No se encontraron productos.</td>
                            </tr>
                        </table>
                    </EmptyDataTemplate>
                    <EmptyItemTemplate>
                        <td runat="server" />
                    </EmptyItemTemplate>
                    <GroupTemplate>
                        <tr id="itemPlaceholderContainer" runat="server">
                            <td id="itemPlaceholder" runat="server"></td>
                        </tr>
                    </GroupTemplate>
                    <ItemTemplate>
                        <td runat="server" >
                            <div class="articulo tarjeta-articulo">
                                <asp:ImageButton ID="imgbtnArticulo" CssClass="imagen__articulo" runat="server" CommandName="cmdverArticulo" CommandArgument='<%# Eval("ID")%>' ImageUrl='<%# Eval("ImagenURL")%>' OnCommand="imgbtnArticulo_Command" />

                                <ul class="info__articulo">
                                    <li> <asp:LinkButton ID="NombreLabel" CssClass="lvnombre" runat="server" CommandName="cmdverArticulo" CommandArgument='<%# Eval("ID")%>' Text='<%# Eval("Nombre") %>' OnCommand="imgbtnArticulo_Command"></asp:LinkButton> </li>
                                    <li> <asp:LinkButton ID="VendedorLabel" CssClass="lvvendedor" runat="server" Text='<%# Eval("Vendedor") %>' CommandName="cmdVerUsuario" CommandArgument='<%# Eval("Vendedor") %>' OnCommand="imgbtnArticulo_Command"/> </li>
                                    <li> <asp:Label ID="PrecioLabel" runat="server" CssClass="lvprecio" Text='<%# Eval("Precio")  %>' /> </li>
                                </ul>
                                <asp:Button ID="btnSeleccionar" runat="server" CommandArgument='<%# Eval("ID") %>' CommandName="eventoSeleccionar" CssClass="button" OnCommand="btnSeleccionar_Command" Style="margin: auto" Text="Añadir al carrito" Width="80%" />
                        </td>
                    </ItemTemplate>
                    <LayoutTemplate>
                        <table runat="server">
                            <tr runat="server">
                                <td runat="server">
                                    <table id="groupPlaceholderContainer" runat="server" class="articulos">
                                        <tr id="groupPlaceholder" runat="server">
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr runat="server">
                                <td runat="server" style="text-align: center; background-color: #CCCCCC; font-family: Verdana, Arial, Helvetica, sans-serif; color: #000000;">
                                    <asp:DataPager ID="DataPager1" runat="server" PageSize="12">
                                        <Fields>
                                            <asp:NextPreviousPagerField ButtonType="Button" ShowFirstPageButton="True" ShowNextPageButton="False" ShowPreviousPageButton="False" />
                                            <asp:NumericPagerField />
                                            <asp:NextPreviousPagerField ButtonType="Button" ShowLastPageButton="True" ShowNextPageButton="False" ShowPreviousPageButton="False" />
                                        </Fields>
                                    </asp:DataPager>
                                </td>
                            </tr>
                        </table>
                    </LayoutTemplate>
                </asp:ListView>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:TPINTEGRADORConnectionString %>" SelectCommand="SELECT [ID_Articulo] as ID ,[ID_Vendedor_Articulo] as Vendedor ,[Nombre_Articulo] as Nombre ,[Descripcion_Articulo] as Descripción ,[Precio_Articulo] as Precio ,[ID_Categoria_Articulo] as [ID Categoría]  ,Categorias.Nombre as [Categoria],[Stock_Articulo] as Stock, [ImagenURL], Estado_Articulo FROM [TPINTEGRADOR].[dbo].[Articulos] INNER JOIN Categorias ON Articulos.ID_Categoria_Articulo = Categorias.ID_Categoria"></asp:SqlDataSource>
            </main>
        </div>
    </form>
</body>
</html>
