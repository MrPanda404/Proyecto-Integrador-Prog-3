<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HomeADMIN.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.HomeADMIN" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Home</title>

    <link rel="preload" as="script" href="../confirm.js" />

    <link rel="stylesheet" type="text/css" href="/style.css" />
    <style type="text/css">
        .auto-style1 {
            width: 300px;
            background-color: #333;
            color: #fff;
            height: 661px;
        }
        .auto-style2 {
            /*width: 80%;*/
        max-width: 1400px;
            border: none 1px transparent;
            margin-right: 0px;
        }
        .auto-style3 {
            margin-left: 40px;
        }
    </style>
</head><body>
    <form id="form1" runat="server">
          <header>
            <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px" />
              <p>Gestión Productos</p>
            <nav>
                <asp:HyperLink ID="hlHome" runat="server" NavigateUrl="~/webFormsADMIN/HomeADMIN.aspx">Home</asp:HyperLink>
                <asp:HyperLink ID="hlPerfil" runat="server" NavigateUrl="~/Principal.aspx">Iniciar Sesion</asp:HyperLink>
                <asp:HyperLink ID="hlSesion" runat="server" NavigateUrl="~/Registro.aspx">Registrarse</asp:HyperLink>
            </nav>
        </header>
        <main class="container">
            <div class="auto-style1">
                <h2>Gestiones</h2>
                <p class="auto-style3">
                    <asp:HyperLink ID="HyperLink4" runat="server" NavigateUrl="~/webFormsADMIN/GestiónCategorias.aspx" Font-Italic="False" Font-Strikeout="False" ForeColor="White">Gestión de categorías</asp:HyperLink>
                </p>
                <p class="auto-style3">
                    <asp:HyperLink ID="HyperLink3" runat="server" NavigateUrl="~/webFormsADMIN/GestionUsuarios.aspx" Font-Strikeout="False" ForeColor="White">Gestión de usuarios</asp:HyperLink>
                </p>
                <h2>Filtros</h2>
                <ul class="menu-filtros">
                    <li>
                        Mostrar por Categoría:
                        <asp:DropDownList ID="ddlCategorias" runat="server" DataTextField="&quot;Nombre&quot;"></asp:DropDownList>
                    </li>
                    <li>
                        <p>
                            Precio: 
                        </p>
                        <asp:TextBox ID="txtMinimoP" runat="server" placeholder="Mínimo"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revMinP" runat="server" ControlToValidate="txtMinimoP" ValidationExpression="^\d+$" ValidationGroup="Filtros">Debe de ser un valor numerico válido</asp:RegularExpressionValidator>
                        <asp:TextBox ID="txtMaximoP" runat="server" placeholder="Máximo"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revMaxP" runat="server" ControlToValidate="txtMaximoP" ValidationExpression="^\d+$" ValidationGroup="Filtros">Debe de ser un valor numerico válido</asp:RegularExpressionValidator>
                    </li>
                    <li>
                        <p>
                            Stock:</p>
                        <asp:TextBox ID="txtMinimoS" runat="server" placeholder="Mínimo"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revMinS" runat="server" ErrorMessage="RegularExpressionValidator" ControlToValidate="txtMinimoS" ValidationExpression="^\d+$" ValidationGroup="Filtros">Debe ingresar un número válido.</asp:RegularExpressionValidator>
                        <asp:TextBox ID="txtMaximoS" runat="server" placeholder="Máximo"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revMaxS" runat="server" ErrorMessage="RegularExpressionValidator" ControlToValidate="txtMaximoS" ValidationExpression="^\d+$" ValidationGroup="Filtros">Debe ingresar un número válido.</asp:RegularExpressionValidator>
                    </li>
                </ul>
                <p>
                    &nbsp;</p>
                <p>
                    <asp:CheckBox ID="chbBaja" runat="server" Text="Mostrar sólo artículo dados de baja" />
                </p>
                <p>
                    <asp:Button ID="btnQuitarFiltros" runat="server" Text="Quitar Filtros" OnClick="btnQuitarFiltros_Click" />
                    <asp:Button ID="btnAplicarFiltros" runat="server" OnClick="btnAplicarFiltros_Click" Text="Aplicar Filtros" ValidationGroup="Filtros" />
                </p>
            </div>
            <div class="contenido-principal">
                <div class="barra-busqueda">
                    <asp:Label ID="lblBuscarProducto" runat="server" Text="Buscar Producto por nombre:   "></asp:Label>
                    <asp:TextBox ID="txtBusqueda" runat="server" Width="446px" Height="19px"></asp:TextBox>
                    <asp:Button ID="btnBuscar" runat="server" Text="Buscar" Width="114px" OnClick="btnBuscar_Click" ValidationGroup="GrupoBuscar" Height="24px" />
                    <asp:Button ID="btnMostrarTodos" runat="server" OnClick="btnMostrarTodos_Click" Text="Mostrar Todos" Height="24px" Width="114px" />
                    <br />
                    <asp:RequiredFieldValidator ID="rfvBusquedaProductos" runat="server" ControlToValidate="txtBusqueda" ValidationGroup="GrupoBuscar">* Ingrese un nombre de producto</asp:RequiredFieldValidator>
                </div>
                <asp:GridView ID="gvArticulos" runat="server" AutoGenerateColumns="False" AllowPaging="True" CssClass="auto-style2" OnPageIndexChanging="gvArticulos_PageIndexChanging" OnRowDataBound="gvArticulos_RowDataBound" EmptyDataText="No se encontraron registros." OnRowCommand="gvArticulos_RowCommand" Height="328px" HorizontalAlign="Center" OnSelectedIndexChanged="gvArticulos_SelectedIndexChanged" PageSize="7" Width="1086px">
                    <AlternatingRowStyle CssClass="alter-rows" />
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
                            <EditItemTemplate>
                                <asp:Image ID="imgArticulo" runat="server" ImageUrl='<%# Bind("ImagenURL") %>' Width="50px" Height="50px" />
                            </EditItemTemplate>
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
                            <ItemStyle HorizontalAlign="Center" />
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
                            <ItemStyle HorizontalAlign="Center" />
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Precio Unitario">
                            <EditItemTemplate>
                                <asp:TextBox ID="txt_eit_preciou" runat="server" Text='<%# Bind("Precio") %>'></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvPrecioEdit" runat="server" ControlToValidate="txt_eit_preciou" ErrorMessage="Debe ingresar un precio." ForeColor="Red" ValidationGroup="GrupoEdit">*</asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="revPrecioEdit" runat="server" ControlToValidate="txt_eit_preciou" ErrorMessage="Debe ingresar un precio válido." ForeColor="Red" ValidationExpression="^\d{0,6}\.?\d{0,2}$" ValidationGroup="GrupoEdit">*</asp:RegularExpressionValidator>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_preciou" runat="server" Text='<%# Bind("Precio") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="ID Vendedor">
                            <EditItemTemplate>
                                <asp:Label ID="lbl_eit_idvendedor" runat="server" Text='<%# Bind("IdVendedor") %>'></asp:Label>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_idvendedor" runat="server" Text='<%# Bind("IdVendedor") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Estado">
                            <EditItemTemplate>
                                <asp:CheckBox ID="chb_eit_estado" runat="server" Checked='<%# Bind("Estado_Articulo") %>' />
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:CheckBox ID="chb_it_estado" runat="server" Checked='<%# Bind("Estado_Articulo") %>' Enabled="False" />
                            </ItemTemplate>
                            <ItemStyle HorizontalAlign="Center" />
                        </asp:TemplateField>
                    </Columns>
                    <HeaderStyle CssClass="header" />
                    <PagerStyle CssClass="pager" />
                    <RowStyle CssClass="rows" />
                </asp:GridView>
                <br />
                <asp:Label ID="lblMensaje" runat="server"></asp:Label>
                <br />
                <asp:ValidationSummary ID="validationSumaryEdit" runat="server" ValidationGroup="GrupoEdit" />
            </div>
        </main> </form> 
<script src="../confirm.js"></script>
</body> </html>
