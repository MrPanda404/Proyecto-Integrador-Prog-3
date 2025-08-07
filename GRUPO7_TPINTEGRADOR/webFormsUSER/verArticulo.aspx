<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="verArticulo.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.webFormsUSER.verArticulo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Articulo: </title>
    <link rel="stylesheet" type="text/css" href="/style.css"/>
    <style type="text/css">
        main {
            max-width: 1400px;
            margin: auto;
            background-color: #f2f2f2;
            padding: 2rem;
            display:grid;
            grid-template-areas: "img info info info info"
                       "similares similares similares similares similares";
                       
        }
        ul li + li {
            margin-top: 1.5rem;
        }
    </style>
</head>
<body>
       <form id="form1" runat="server">
        <header>
            <asp:HyperLink ID="hlImgHome" runat="server" NavigateUrl="~/Home.aspx">
                <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px" />
            </asp:HyperLink>
              <p>
                  <asp:Label ID="lblnombreEmpresa" runat="server">TPINTEGRADOR</asp:Label>
            </p>
            <nav>
                <asp:HyperLink ID="hlHome" runat="server" NavigateUrl="~/Home.aspx">Home</asp:HyperLink>
                <asp:HyperLink ID="hlPerfil" runat="server" NavigateUrl="~/Principal.aspx">Iniciar Sesion</asp:HyperLink>
                <asp:HyperLink ID="hlSesion" runat="server" NavigateUrl="~/Registro.aspx">Registrarse</asp:HyperLink>
            </nav>
        </header>
           <main>
               <asp:Image ID="imgArticulo" runat="server" Style="max-height: 300px; grid-area: img; margin:auto" />
               <ul style="list-style:none; grid-area: info">
                   <li>
                    <asp:Label ID="lblnombreArticulo" runat="server" CssClass="lvnombre"></asp:Label>
                   </li>
                   <li>
                    <asp:Label ID="lblDescripción" runat="server" Font-Size="Small"></asp:Label>
                   </li>
                   <li>
                       <asp:LinkButton ID="lblVendedor" runat="server" CssClass="lvvendedor" OnClick="lblVendedor_Click"></asp:LinkButton>
                   </li>
                   <li>
                    <asp:Label ID="lblCategoria" runat="server" CssClass="lvcategoria" Font-Size="Medium"></asp:Label>
                   </li>
                   <li>
                    <asp:Label ID="lblPrecio" runat="server" CssClass="lvprecio" Font-Size="Large"></asp:Label>
                   </li>
                   <li>
                    <asp:HyperLink ID="hlCompraActual" runat="server" NavigateUrl="~/webFormsUSER/CompraActual.aspx">Ir al carrito de compras</asp:HyperLink>
                   </li>
                   <li>
                    <asp:Button ID="btnagregarArticulo" runat="server" Text="Agregar al carrito"  OnClick="btnagregarArticulo_Click" CssClass="button" Style="margin: 0"/>
                   </li>
               </ul>
               <div style="margin-top: 6rem; grid-area: similares">
               <p>ARTICULOS SIMILARESTICULOS SIMILARESTICULOS SIMILARES</p>
                    <asp:ListView ID="lvSimilares" runat="server">
                        <AlternatingItemTemplate>
                            <td runat="server" class="auto-style47">
                                <br />
                                <asp:ImageButton ID="imgbtnArticuloSimilar" runat="server" CommandName="cmdverArticuloSimilar" CommandArgument='<%# Eval("ID_Articulo") %>' Height="120px" ImageUrl='<%# Eval("ImagenURL") %>' Width="120px" OnCommand="imgbtnArticuloSimilar_Command"/>
                                <br />
                                <asp:Label ID="lblITNombre" runat="server" Font-Bold="True" Font-Size="Medium" Text='<%# Eval("Nombre_Articulo") %>'></asp:Label>
                                <br />
                                <br />
                            </td>
                        </AlternatingItemTemplate>
                        <EditItemTemplate>
                            <td runat="server" style="">
                                <asp:ImageButton ID="imgbtnArticuloSimilar" runat="server" CommandName="cmdverArticuloSimilar" CommandArgument='<%# Eval("ID_Articulo") %>' Height="120px" ImageUrl='<%# Eval("ImagenURL") %>' Width="120px" OnCommand="imgbtnArticuloSimilar_Command"/>
                                <br />
                                <asp:Label ID="lblITNombre" runat="server" Text='<%# Eval("Nombre_Articulo") %>'></asp:Label>
                                <br />
                                <br />
                            </td>
                        </EditItemTemplate>
                        <EmptyDataTemplate>
                            <table style="">
                                <tr>
                                    <td>No se han devuelto datos.</td>
                                </tr>
                            </table>
                        </EmptyDataTemplate>
                        <InsertItemTemplate>
                            <td runat="server" style="">ImagenURL:
                                <asp:TextBox ID="ImagenURLTextBox" runat="server" Text='<%# Bind("ImagenURL") %>' />
                                <br />Nombre_Articulo:
                                <asp:TextBox ID="Nombre_ArticuloTextBox" runat="server" Text='<%# Bind("Nombre_Articulo") %>' />
                                <br />ID_Articulo:
                                <asp:TextBox ID="ID_ArticuloTextBox" runat="server" Text='<%# Bind("ID_Articulo") %>' />
                                <br />
                                <asp:Button ID="InsertButton" runat="server" CommandName="Insert" Text="Insertar" />
                                <asp:Button ID="CancelButton" runat="server" CommandName="Cancel" Text="Borrar" />
                            </td>
                        </InsertItemTemplate>
                        <ItemTemplate>
                            <td runat="server" style="">
                                <br />
                                <asp:ImageButton ID="imgbtnArticuloSimilar" runat="server" CommandName="cmdverArticuloSimilar" CommandArgument='<%# Eval("ID_Articulo") %>' Height="120px" ImageUrl='<%# Eval("ImagenURL") %>' Width="120px" OnCommand="imgbtnArticuloSimilar_Command"/>
                                <br />
                                <asp:Label ID="lblITNombre" runat="server" Font-Bold="True" Font-Size="Medium" Text='<%# Eval("Nombre_Articulo") %>' />
                                <br />
                                <br />
                            </td>
                        </ItemTemplate>
                        <LayoutTemplate>
                            <table runat="server" border="0" style="">
                                <tr id="itemPlaceholderContainer" runat="server">
                                    <td id="itemPlaceholder" runat="server"></td>
                                </tr>
                            </table>
                            <div style="">
                            </div>
                        </LayoutTemplate>
                        <SelectedItemTemplate>
                            <td runat="server" style="">ImagenURL:
                                <asp:Label ID="ImagenURLLabel" runat="server" Text='<%# Eval("ImagenURL") %>' />
                                <br />
                                Nombre_Articulo:
                                <asp:Label ID="Nombre_ArticuloLabel" runat="server" Text='<%# Eval("Nombre_Articulo") %>' />
                                <br />
                                ID_Articulo:
                                <asp:Label ID="ID_ArticuloLabel" runat="server" Text='<%# Eval("ID_Articulo") %>' />
                                <br />
                            </td>
                        </SelectedItemTemplate>
                    </asp:ListView>
                   </div>
               </main>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:TPINTEGRADORConnectionString %>" SelectCommand="SELECT ImagenURL, Nombre_Articulo,ID_Articulo from Articulos inner join Categorias on ID_Categoria=ID_Categoria "></asp:SqlDataSource>
    </form>
</body>
</html>