<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HistorialVentas.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.HistorialVentas" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Historial de Ventas</title>
    <link rel="stylesheet" type="text/css" href="/style.css"/>
      <style>
        main {
            display: flex;
            margin: auto;
            min-height: 100vh;
        }
          .contenido-principal {
              margin-right: auto;
              margin-left: auto;
          }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <asp:HyperLink ID="hlImgHome" runat="server" NavigateUrl="~/Home.aspx">
                <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px" />
            </asp:HyperLink>
              <p>Historial Ventas</p>
            <nav>
                <asp:HyperLink ID="hlHome" runat="server" NavigateUrl="~/Home.aspx">Home</asp:HyperLink>
                <asp:HyperLink ID="hlPerfil" runat="server" NavigateUrl="~/Principal.aspx">Iniciar Sesion</asp:HyperLink>
                <asp:HyperLink ID="hlSesion" runat="server" NavigateUrl="~/Registro.aspx">Registrarse</asp:HyperLink>
            </nav>
        </header>
        <main>
            <div class="menu-izquierda">
                <p>Fecha:</p>
                <p>Desde</p>
                <asp:Calendar ID="fechaInicio" runat="server"></asp:Calendar>
                <p>Hasta</p>
                <asp:Calendar ID="fechaFin" runat="server"></asp:Calendar>
                <p>Total mínimo</p>
                <asp:TextBox ID="txtTotalMin" runat="server"></asp:TextBox>
                <asp:RegularExpressionValidator ID="revMin" runat="server" ControlToValidate="txtTotalMin" ValidationExpression="^\d+$" ValidationGroup="Filtros">Debe de ser un valor numerico válido</asp:RegularExpressionValidator>
                <p>Total máximo</p>
                <asp:TextBox ID="txtTotalMax" runat="server"></asp:TextBox>
                <asp:RegularExpressionValidator ID="revMax" runat="server" ControlToValidate="txtTotalMax" ValidationExpression="^\d+$" ValidationGroup="Filtros">Debe de ser un valor numerico válido</asp:RegularExpressionValidator>
                <br />
                <asp:Button ID="btnAplicarFiltro" runat="server" Text="Aplicar Filtros" OnClick="btnAplicarFiltro_Click" ValidationGroup="Filtros" CssClass="button"/>
                <asp:Button ID="btnQuitarFiltro" runat="server" Text="Quitar Filtros" OnClick="btnQuitarFiltro_Click" CssClass="button"/>
            </div>
            <div class="contenido-principal">
                <asp:GridView ID="gvVentas" runat="server" CssClass="datagrid" AllowPaging="True" OnRowCommand="gvVentas_RowCommand" EmptyDataText="No se han registrado ventas." AutoGenerateColumns="False" OnPageIndexChanging="gvVentas_PageIndexChanging">
                    <AlternatingRowStyle CssClass="alter-rows" />
                    <Columns>
                        <asp:TemplateField>
                            <ItemTemplate>
                                <asp:LinkButton ID="btnVerDetalle" runat="server" CommandArgument='<%# Eval("Nro Transaccion") %>' CommandName="verDetalle">Ver detalle</asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Nro Transaccion">
                            <ItemTemplate>
                                <asp:Label ID="lblIdTransaccion" runat="server" Text='<%# Eval("Nro Transaccion") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Comprador">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnVerComprador" runat="server" CommandArgument='<%# Eval("Comprador") %>' CommandName="verUsuario"><%# Eval("Comprador") %></asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="Fecha" DataFormatString="{0:dd/MM/yyyy}" HeaderText="Fecha" />
                        <asp:TemplateField HeaderText="Total">
                            <ItemTemplate>
                                <asp:Label ID="lblTotal" runat="server" Text='<%# "$" + Eval("Total") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <HeaderStyle CssClass="header" />
                    <PagerStyle CssClass="pager" />
                    <RowStyle CssClass="rows" />
                </asp:GridView>
                <div>
                    Seleccionar mes:<br/>
                    <asp:DropDownList ID="ddlAnios" runat="server" OnSelectedIndexChanged="ddlAnios_SelectedIndexChanged" AutoPostBack="True"></asp:DropDownList>
                    <asp:DropDownList ID="ddlMeses" runat="server" OnSelectedIndexChanged="ddlMeses_SelectedIndexChanged" AutoPostBack="True"></asp:DropDownList>
                    <br />
                    <br />
                    <asp:Label ID="lblRecaudado" runat="server" Font-Bold="True" Font-Size="Medium"></asp:Label>
                </div>
            </div>
        </main>
    </form>
</body>
</html>
