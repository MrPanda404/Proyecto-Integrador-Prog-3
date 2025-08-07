<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GestionUsuarios.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.GestionUsuarios" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Gestion de Usuarios</title>
    <link rel="preload" as="script" href="../confirm.js" />
    <link rel="stylesheet" type="text/css" href="/style.css" />
    <style type="text/css">
        .barra-busqueda {
            display: flex;
            justify-content: center;
            align-items: center;
            padding-top: 2rem;
        }
        
        .barra-busqueda input {
            margin-left: 10px;
            height: 35px;
        }

        .menu-izquierda {
            width: 250px;
            background-color: #333;
            color: #fff; 
            padding: 1rem;
            min-height: 100vh;
        }

        .menu-izquierda ul {
            list-style: none;
            padding: 0;
        }

        .menu-izquierda li {
            margin: 1rem 0;
        }

        .menu-izquierda a {
            text-decoration: none;
            color: #fff;
        }

        .menu-izquierda a:hover {
            background-color: #555;
        }
        main {
            margin-left: auto;
            margin-right: auto;
        }
        .filtros {
            padding: 2rem;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <asp:HyperLink ID="hlGoHome" runat="server" NavigateUrl="~/Home.aspx">
                <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px"/>
            </asp:HyperLink>
            <h1>Gestion de Usuarios</h1>
            <nav>
                <asp:HyperLink ID="hlHome" runat="server" NavigateUrl="~/Home.aspx">Home</asp:HyperLink>
                <asp:HyperLink ID="hlPerfil" runat="server" NavigateUrl="~/Principal.aspx">Iniciar Sesion</asp:HyperLink>
                <asp:HyperLink ID="hlSesion" runat="server" NavigateUrl="~/Registro.aspx">Registrarse</asp:HyperLink>
            </nav>
        </header>
        <div class="container">
            <div class="menu-izquierda">
                <ul>
                    <li>
                        <asp:HyperLink ID="HyperLink1" runat="server" CssClass="auto-style12" NavigateUrl="~/webFormsADMIN/HomeADMIN.aspx">Gestion de productos</asp:HyperLink></li>
                    <li><asp:HyperLink ID="HyperLink2" runat="server" CssClass="auto-style12" NavigateUrl="~/webFormsADMIN/GestiónCategorias.aspx">Gestion de categorías</asp:HyperLink></li>
                </ul>
            </div>
        <main>
            <div class="barra-busqueda">
                <asp:Label ID="lblBusqueda" runat="server" Text="Buscar usuario por nombre:"></asp:Label>
                <asp:TextBox ID="txtUsuario" runat="server"></asp:TextBox>
                <asp:Button ID="btnBuscar" runat="server" Text="Buscar" OnClick="btnBuscar_Click"  />
                <asp:Button ID="btnMostrarTodos" runat="server" OnClick="btnMostrarTodos_Click" Text="Mostrar Todos"  />
            </div>
            <div class="filtros">
                <asp:CheckBox ID="ckAdmins" runat="server" OnCheckedChanged="ckAdmins_CheckedChanged" Text="Mostrar solo admins" />
                <asp:CheckBox ID="ckUsuariosBaja" runat="server" OnCheckedChanged="ckUsuariosBaja_CheckedChanged" Text="Mostrar usuarios dados de baja" />
                <asp:Button ID="btnAplicarFiltros" runat="server" OnClick="btnAplicarFiltros_Click" Text="Aplicar Filtros" />
                <asp:Button ID="btnQuitarFiltro" runat="server" Text="Quitar Filtros" OnClick="btnQuitarFiltro_Click" />
            </div>

            <asp:GridView ID="gvUsuarios" runat="server" AutoGenerateColumns="False" AllowPaging="True" OnPageIndexChanging="gvUsuarios_PageIndexChanging" EmptyDataText="No hay registros." OnRowCommand="gvUsuarios_RowCommand" CssClass="datagrid">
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
                            <asp:Label ID="lblIdUsuario" runat="server" Text='<%# Bind("ID_USUARIO") %>'></asp:Label>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="lblIdUsuario" runat="server" Text='<%# Bind("ID_USUARIO") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Nombre">
                        <EditItemTemplate>
                            <asp:TextBox ID="txtNombre" runat="server" Text='<%# Bind("NOMBRE") %>'></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre" ForeColor="Red" ValidationGroup="GrupoEdit" ErrorMessage="Debe ingresar un nombre de usuario.">*</asp:RequiredFieldValidator>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="lblNombre" runat="server" Text='<%# Bind("NOMBRE") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Correo">
                        <EditItemTemplate>
                            <asp:TextBox ID="txtCorreo" runat="server" Text='<%# Bind("CORREO") %>'></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo" ForeColor="Red" ValidationGroup="GrupoEdit" ErrorMessage="Debe ingresar un correo electrónico.">*</asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revCorreo" runat="server" ControlToValidate="txtCorreo" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="GrupoEdit" ErrorMessage="El correo ingresado debe ser válido.">*</asp:RegularExpressionValidator>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="lblCorreo" runat="server" Text='<%# Bind("CORREO") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Teléfono">
                        <EditItemTemplate>
                            <asp:TextBox ID="txtTelefono" runat="server" Text='<%# Bind("TELEFONO") %>'></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvTelefono" runat="server" ControlToValidate="txtTelefono" ErrorMessage="Debe ingresar un teléfono." ValidationGroup="GrupoEdit">*</asp:RequiredFieldValidator>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="lblTelefono" runat="server" Text='<%# Bind("TELEFONO") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Dirección">
                        <EditItemTemplate>
                            <asp:TextBox ID="txtDireccion" runat="server" Text='<%# Bind("DIRECCION") %>'></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvDireccion" runat="server" ControlToValidate="txtDireccion" ErrorMessage="Debe ingresar una dirección." ValidationGroup="GrupoEdit">*</asp:RequiredFieldValidator>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="lblDireccion" runat="server" Text='<%# Bind("DIRECCION") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Admin">
                        <EditItemTemplate>
                            <asp:CheckBox ID="ckAdmin" runat="server" Checked='<%# Bind("ADMINISTRADOR") %>'></asp:CheckBox>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:CheckBox ID="lblAdmin" runat="server" Checked='<%# Bind("ADMINISTRADOR") %>' Enabled="False"></asp:CheckBox>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Activo">
                        <EditItemTemplate>
                            <asp:CheckBox ID="ckActivo" runat="server" Checked='<%# Bind("ACTIVO") %>'></asp:CheckBox>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:CheckBox ID="lblActivo" runat="server" Checked='<%# Bind("ACTIVO") %>' Enabled="False"></asp:CheckBox>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Password">
                        <EditItemTemplate>
                            <asp:TextBox ID="txtPassword" runat="server" Text='<%# Bind("PASSWORD") %>'></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPsswrd" runat="server" ControlToValidate="txtPassword" ForeColor="Red" ValidationGroup="GrupoEdit">*</asp:RequiredFieldValidator>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="lblPassword" runat="server" Text='<%# Bind("PASSWORD") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <HeaderStyle CssClass="header" />
                <PagerStyle CssClass="pager" />
                <RowStyle CssClass="rows" />
            </asp:GridView>

            <asp:Label ID="lblMensaje" runat="server"></asp:Label>

        <asp:ValidationSummary ID="validationSumaryEdit" runat="server" ValidationGroup="GrupoEdit" />
        </main>
        </div>
    </form>
<script src="../confirm.js"></script>
</body></html>
