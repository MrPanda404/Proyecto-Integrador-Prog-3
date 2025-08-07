<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MisPublicaciones.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.webFormsUSER.MisPublicaciones" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Mis Publicaciones</title>
    <link rel="preload" as="script" href="../confirm.js" />
    <link rel="stylesheet" type="text/css" href="/style.css"/>
    <style>
        main {
            display: flex;
            margin: auto;
            min-height: 100vh;
        }

        .barra-busqueda{
            margin: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            padding-top: 2rem;
            box-shadow: 2px 2px 3px 1px rgba(0,0,0,0.4);
            border: 1px solid #2f2f2f;
            border-radius: 4px;
        }

        #txtBuscar{
            margin-right: 25px;
        }

        #BtnBuscar{
            margin-right: 5px;
            width: 100px;
        }

        .grid-publicaciones{
            margin: 10px;
            padding: 15px;
            box-shadow: 2px 2px 3px 1px rgba(0,0,0,0.4);
            border: 1px solid #2f2f2f;
            border-radius: 4px;
        }

        .informacion-stock{
            margin: 10px;
            padding: 25px;
            width: fit-content;
            box-shadow: 2px 2px 3px 1px rgba(0,0,0,0.4);
            border: 1px solid #2f2f2f;
            border-radius: 4px;
        }

        #gvPocoStock{
            margin: 10px;
        }

    </style>
</head>
<body>
       <form id="form1" runat="server">
        <header>
            <asp:HyperLink ID="hlImgHome" runat="server" NavigateUrl="~/Home.aspx"> <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px" />
            </asp:HyperLink>
              <p>Mis publicaciones</p>
            <nav>
                <asp:HyperLink ID="hlHome" runat="server" NavigateUrl="~/Home.aspx">Home</asp:HyperLink>
                <asp:HyperLink ID="hlPerfil" runat="server" NavigateUrl="~/Principal.aspx">Iniciar Sesion</asp:HyperLink>
                <asp:HyperLink ID="hlSesion" runat="server" NavigateUrl="~/Registro.aspx">Registrarse</asp:HyperLink>
            </nav>
        </header>
           <main>
               <div class="menu-izquierda">
                   <h2>Filtros</h2>
                   <ul class="menu-filtros">
                       <li>Mostrar por Categoría:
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
                           <p>Stock:</p>
                           <asp:TextBox ID="txtMinimoS" runat="server" placeholder="Mínimo"></asp:TextBox>
                           <asp:RegularExpressionValidator ID="revMinS" runat="server" ErrorMessage="RegularExpressionValidator" ControlToValidate="txtMinimoS" ValidationExpression="^\d+$" ValidationGroup="Filtros">Debe ingresar un número válido.</asp:RegularExpressionValidator>
                           <asp:TextBox ID="txtMaximoS" runat="server" placeholder="Máximo"></asp:TextBox>
                           <asp:RegularExpressionValidator ID="revMaxS" runat="server" ErrorMessage="RegularExpressionValidator" ControlToValidate="txtMaximoS" ValidationExpression="^\d+$" ValidationGroup="Filtros">Debe ingresar un número válido.</asp:RegularExpressionValidator>
                       </li>
                       <li>
                           <asp:Button ID="btnAplicarFiltros" runat="server" OnClick="btnAplicarFiltros_Click" Text="Aplicar Filtros" ValidationGroup="Filtros" />
                           <asp:Button ID="btnQuitarFiltros" runat="server" Text="Quitar Filtros" OnClick="btnQuitarFiltros_Click" />
                       </li>
                   </ul>
               </div>
               <div class="contenido-principal">
                   <div class="barra-busqueda">
                       <asp:TextBox ID="txtBuscar" runat="server" Width="500px"></asp:TextBox>
                       <asp:Button ID="BtnBuscar" runat="server" Text="Buscar" OnClick="BtnBuscar_Click" />
                       <asp:Button ID="btnMostrarTodos" runat="server" Text="Mostrar Todos" OnClick="btnMostrarTodos_Click" />
                   </div>
                   <div class="grid-publicaciones">
                           <asp:GridView ID="gvMisPublicaciones" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="None" BorderWidth="1px" CellPadding="3" GridLines="Vertical" AutoGenerateColumns="False" OnRowDataBound="gvMisPublicaciones_RowDataBound" AllowPaging="True" OnPageIndexChanging="gvMisPublicaciones_PageIndexChanging" OnRowCommand="gvMisPublicaciones_RowCommand">
                            <Columns>
                                <asp:TemplateField HeaderText="">
                                    <EditItemTemplate>
                                    <asp:LinkButton ID="btnAceptar" runat="server" Text="Aceptar" CommandName="Aceptar" CommandArgument="<%# ((GridViewRow) Container).RowIndex %>" OnClientClick="return confirmarModificar()" ValidationGroup="GrupoEdit"></asp:LinkButton>
                                    <asp:LinkButton ID="btnCancel" runat="server" Text="Cancelar" CommandArgument="<%# ((GridViewRow) Container).RowIndex %>" CommandName="Cancelar"></asp:LinkButton>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnEditar" runat="server" Text="Editar" CommandName="Modificar" CommandArgument="<%# ((GridViewRow) Container).RowIndex %>"></asp:LinkButton>
                                    <asp:LinkButton ID="btnEliminar" runat="server" Text="Eliminar" CommandName="Eliminar" CommandArgument="<%# ((GridViewRow) Container).RowIndex %>" OnClientClick="return confirmarEliminar()"></asp:LinkButton>
                                </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="ID Artículo">
                                   <EditItemTemplate>
                                       <asp:Label ID="lbl_eit_id" runat="server" Text='<%# Bind("ID") %>'></asp:Label>
                                   </EditItemTemplate>
                                   <ItemTemplate>
                                       <asp:Label ID="lbl_it_id" runat="server" Text='<%# Bind("ID") %>'></asp:Label>
                                   </ItemTemplate>
                               </asp:TemplateField>
                               <asp:TemplateField HeaderText="Imagen">
                                   <ItemTemplate>
                                       <asp:Image ID="imgArticulo" runat="server" ImageUrl='<%# Bind("ImagenURL") %>' Width="50px" Height="50px" />
                                   </ItemTemplate>
                               </asp:TemplateField>
                               <asp:TemplateField HeaderText="Nombre">
                                   <EditItemTemplate>
                                       <asp:TextBox ID="txt_eit_nombre" runat="server" Text='<%# Bind("Nombre") %>'></asp:TextBox>
                                       <asp:RequiredFieldValidator ID="rfvNombreEdit" runat="server" ControlToValidate="txt_eit_nombre" ErrorMessage="Debe ingresar un nombre." ForeColor="Red" ValidationGroup="GrupoEdit">*</asp:RequiredFieldValidator>
                                   </EditItemTemplate>
                                   <ItemTemplate>
                                       <asp:Label ID="lbl_it_nombre" runat="server" Text='<%# Bind("Nombre") %>'></asp:Label>
                                   </ItemTemplate>
                               </asp:TemplateField>
                               <asp:TemplateField HeaderText="Descripción">
                                   <EditItemTemplate>
                                       <asp:TextBox ID="txt_eit_descripcion" runat="server" Text='<%# Bind("Descripción") %>'></asp:TextBox>
                                       <asp:RequiredFieldValidator ID="rfvDescripcionEdit" runat="server" ControlToValidate="txt_eit_descripcion" ErrorMessage="Debe ingresar una descripción." ForeColor="Red" ValidationGroup="GrupoEdit">*</asp:RequiredFieldValidator>
                                   </EditItemTemplate>
                                   <ItemTemplate>
                                       <asp:Label ID="lbl_it_descripcion" runat="server" Text='<%# Bind("Descripción") %>'></asp:Label>
                                   </ItemTemplate>
                               </asp:TemplateField>
                               <asp:TemplateField HeaderText="Categoría">
                                   <EditItemTemplate>
                                       <asp:DropDownList ID="ddl_eit_categoria" runat="server">
                                       </asp:DropDownList>
                                   </EditItemTemplate>
                                   <ItemTemplate>
                                       <asp:Label ID="lbl_it_categoria" runat="server" Text='<%# Bind("[Categoria]") %>'></asp:Label>
                                   </ItemTemplate>
                               </asp:TemplateField>
                               <asp:TemplateField HeaderText="Cantidad en Stock">
                                   <EditItemTemplate>
                                       <asp:TextBox ID="txt_eit_stock" runat="server" Text='<%# Bind("Stock") %>'></asp:TextBox>
                                       <asp:RequiredFieldValidator ID="rfvStockEdit" runat="server" ControlToValidate="txt_eit_stock" ErrorMessage="Debe ingresar un stock." ForeColor="Red" ValidationGroup="GrupoEdit">*</asp:RequiredFieldValidator>
                                       <asp:RegularExpressionValidator ID="revStockEdit" runat="server" ControlToValidate="txt_eit_stock" ErrorMessage="Debe ingresar un stock valido." ForeColor="Red" ValidationExpression="^\d+$" ValidationGroup="GrupoEdit">*</asp:RegularExpressionValidator>
                                   </EditItemTemplate>
                                   <ItemTemplate>
                                       <asp:Label ID="lbl_it_stock" runat="server" Text='<%# Bind("Stock") %>'></asp:Label>
                                   </ItemTemplate>
                               </asp:TemplateField>
                               <asp:TemplateField HeaderText="Precio Unitario">
                                   <EditItemTemplate>
                                       <asp:TextBox ID="txt_eit_preciou" runat="server" Text='<%# Bind("Precio") %>'></asp:TextBox>
                                       <asp:RequiredFieldValidator ID="rfvPrecioEdit" runat="server" ControlToValidate="txt_eit_preciou" ErrorMessage="Debe ingresar un precio." ForeColor="Red" ValidationGroup="GrupoEdit">*</asp:RequiredFieldValidator>
                                   </EditItemTemplate>
                                   <ItemTemplate>
                                       <asp:Label ID="lbl_it_preciou" runat="server" Text='<%# Bind("Precio") %>'></asp:Label>
                                   </ItemTemplate>
                               </asp:TemplateField>
                               <asp:TemplateField HeaderText="Estado">
                                   <EditItemTemplate>
                                       <asp:CheckBox ID="chb_eit_estado" runat="server" Checked='<%# Bind("Estado_Articulo") %>' />
                                   </EditItemTemplate>
                                   <ItemTemplate>
                                       <asp:CheckBox ID="chb_it_estado" runat="server" Checked='<%# Bind("Estado_Articulo") %>' Enabled="False" />
                                   </ItemTemplate>
                               </asp:TemplateField>
                           </Columns>
                           <AlternatingRowStyle BackColor="Gainsboro" />
                           <FooterStyle BackColor="#CCCCCC" ForeColor="Black" />
                           <HeaderStyle BackColor="#000084" Font-Bold="True" ForeColor="White" />
                           <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                           <RowStyle BackColor="#EEEEEE" ForeColor="Black" />
                           <SelectedRowStyle BackColor="#008A8C" Font-Bold="True" ForeColor="White" />
                           <SortedAscendingCellStyle BackColor="#F1F1F1" />
                           <SortedAscendingHeaderStyle BackColor="#0000A9" />
                           <SortedDescendingCellStyle BackColor="#CAC9C9" />
                           <SortedDescendingHeaderStyle BackColor="#000065" />
                       </asp:GridView>
                       <asp:Label ID="lblAviso" runat="server"></asp:Label>
                   </div>
                   <div class="informacion-stock">
                        <p>Te quedan pocos artículos:</p>
                        <asp:GridView ID="gvPocoStock" runat="server" AutoGenerateColumns="False">
                            <Columns>
                                <asp:TemplateField HeaderText="ID Artículo">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_it_idArticulo" runat="server" Text='<%# Bind("ID_Articulo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Nombre">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_it_Nombre" runat="server" Text='<%# Bind("Nombre_Articulo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Stock">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_it_Stock" runat="server" Text='<%# Bind("Stock_Articulo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                   </div>
               </div>
           </main>
       </form>
    <script src="../confirm.js"></script>
</body></html>
