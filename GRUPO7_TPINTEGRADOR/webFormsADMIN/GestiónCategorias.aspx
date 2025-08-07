<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GestiónCategorias.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.GestiónCategorias" %>

<!DOCTYPE html

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Gestion de Categorias</title>
    <link rel="preload" as="script" href="../confirm.js" />
    <link rel="stylesheet" type="text/css" href="/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px" />
            <h1>Gestion de Categorias</h1>
            <nav>
                <asp:HyperLink ID="hlHome" runat="server" NavigateUrl="~/webFormsADMIN/HomeADMIN.aspx">Home</asp:HyperLink>
                <asp:HyperLink ID="hlPerfil" runat="server" NavigateUrl="~/Principal.aspx">Iniciar Sesion</asp:HyperLink>
                <asp:HyperLink ID="hlSesion" runat="server" NavigateUrl="~/Registro.aspx">Registrarse</asp:HyperLink>
            </nav>
        </header>
        <main class="container">
            <div class="menu-izquierda">
                <div>
                    <h3>Gestiones</h3>
                    <ul>
                        <li> <asp:HyperLink ID="hlGestionProductos" runat="server" NavigateUrl="~/webFormsADMIN/HomeADMIN.aspx">Gestión Productos</asp:HyperLink> </li>
                        <li> <asp:HyperLink ID="hlGestionUsuarios" runat="server" NavigateUrl="~/webFormsADMIN/GestionUsuarios.aspx">Gestión usuarios</asp:HyperLink> </li>
                    </ul>
                    <h3>Agregar Categoría</h3>
                    <p>Nombre:</p>
            <asp:TextBox ID="txtNombreCatAgregar" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvNombreAdd" runat="server" ControlToValidate="txtNombreCatAgregar" ValidationGroup="GrupoAgregar">* Debe ingresar un nombre</asp:RequiredFieldValidator>
                    <p>Descripción:</p>
            <asp:TextBox ID="txtDescCatAgregar" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDescripcionAdd" runat="server" ControlToValidate="txtDescCatAgregar" ValidationGroup="GrupoAgregar">* Debe ingresar una descripción</asp:RequiredFieldValidator>
                    <br />
                    <br />
            <asp:Button ID="btnAgregarCat" runat="server" Text="Agregar Categoría" OnClick="btnAgregarCat_Click" Height="36px" Width="189px" ValidationGroup="GrupoAgregar"/>
                </div>
        <asp:Label ID="lblErrorAgregarCat" runat="server"></asp:Label>
            </div>

            <div class="contenido-principal">
                <div class="listado-categorias-texto">
                    <h3>Listado de Categorías</h3>
                    <asp:Label ID="lblBusqueda" runat="server" Text="Buscar Categoria por nombre:"></asp:Label>
                    <asp:TextBox ID="txtCategoria" runat="server"></asp:TextBox>
                    <asp:Button ID="btnBuscar" runat="server" Text="Buscar" OnClick="btnBuscar_Click" />
                    <asp:Button ID="btnQuitarFiltros" runat="server" CssClass="auto-style4" Text="Mostrar Todos" OnClick="btnQuitarFiltros_Click" />
                    <asp:Button ID="btnActivos" runat="server" OnClick="btnActivos_Click" Text="Mostrar dados de baja" />
                </div>
                <asp:GridView ID="gvCategorias" runat="server" AutoGenerateColumns="False" AllowPaging="True" EmptyDataText="No hay registros." CssClass="datagrid" PageSize="8" OnPageIndexChanging="gvCategorias_PageIndexChanging" OnRowCommand="gvCategorias_RowCommand">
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
                        <asp:TemplateField HeaderText="ID">
                            <EditItemTemplate>
                                <asp:Label ID="lbl_eit_ID" runat="server" Text='<%# Bind("ID_Categoria") %>'></asp:Label>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_ID" runat="server" Text='<%# Bind("ID_Categoria") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Nombre">
                            <EditItemTemplate>
                                <asp:TextBox ID="txt_eit_Nombre" runat="server" Text='<%# Bind("NOMBRE") %>'></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvNombreEdit" runat="server" ControlToValidate="txt_eit_Nombre" ErrorMessage="Debe ingresar un nombre." ForeColor="Red" ValidationGroup="GrupoCategorias">*</asp:RequiredFieldValidator>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_Nombre" runat="server" Text='<%# Bind("NOMBRE") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                            <asp:TemplateField HeaderText="Descripción">
                            <EditItemTemplate>
                                <asp:TextBox ID="txt_eit_Descripcion" runat="server" Text='<%# Bind("DESCRIPCION") %>'></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvDescripcionEdit" runat="server" ControlToValidate="txt_eit_Descripcion" ErrorMessage="Debe ingresar una descripción" ForeColor="Red" ValidationGroup="GrupoCategorias">*</asp:RequiredFieldValidator>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_Descripción" runat="server" Text='<%# Bind("DESCRIPCION") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Estado">
                            <EditItemTemplate>
                                <asp:CheckBox ID="cb_eit_Estado" runat="server" Checked='<%# Bind("ACTIVO") %>'></asp:CheckBox>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:CheckBox ID="cb_it_Estado" runat="server" Checked='<%# Bind("ACTIVO") %>' Enabled="False"></asp:CheckBox>
                            </ItemTemplate>
                        </asp:TemplateField>
                    
                    </Columns>
                    <HeaderStyle CssClass="header" />
                    <PagerStyle CssClass="pager" />
                    <RowStyle CssClass="rows" />
                </asp:GridView>
                <asp:Label ID="lblErrorModificar" runat="server"></asp:Label>
                <br />
                <asp:ValidationSummary ID="vsEdit" runat="server" ValidationGroup="GrupoCategorias" />
            </div>
        </main>
    </form>
<script src="../confirm.js"></script>
</body></html>

