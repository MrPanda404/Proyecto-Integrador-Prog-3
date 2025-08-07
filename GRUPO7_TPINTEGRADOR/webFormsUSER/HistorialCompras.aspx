<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HistorialCompras.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.webFormsUSER.HistorialCompras" %>

<%@ Register assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI.DataVisualization.Charting" tagprefix="asp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Historial de Compras</title>
    <link rel="stylesheet" type="text/css" href="/style.css"/>
    <style>
        main {
            display: flex;
            margin: auto;
            min-height: 100vh;
        }
      
        .contenido-principal {
            align-items:center;
            display: flex;
            justify-content:center;
            margin-right: auto;
            margin-left: auto;
            height: 80vh;
        }

        .grid-compras{
            margin: 10px;
            width: 65%;
            height: fit-content;
            min-height: 425px;
            padding: 15px;
            box-shadow: 2px 2px 3px 1px rgba(0,0,0,0.4);
            border: 1px solid #2f2f2f;
            border-radius: 4px;
        }

        .ventas-por-mes{
            margin: 10px;
            padding: 25px;
            width: auto;
            height: fit-content;
            box-shadow: 2px 2px 3px 1px rgba(0,0,0,0.4);
            border: 1px solid #2f2f2f;
            border-radius: 4px;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
         <header>
            <asp:HyperLink ID="hlImgHome" runat="server" NavigateUrl="~/Home.aspx">
                <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px" />
            </asp:HyperLink>
              <p>Historial Compras</p>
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
                <div class="grid-compras">
                    <p>Historial <b>COMPLETO</b> de compras realizadas: </p>
                    <asp:GridView ID="gvCompras" runat="server" CssClass="datagrid" AllowPaging="True" OnRowCommand="gvCompras_RowCommand" AutoGenerateColumns="False" OnPageIndexChanging="gvCompras_PageIndexChanging">
                        <AlternatingRowStyle CssClass="alter-rows" />
                        <Columns>
                            <asp:TemplateField>
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnVerDetalle" runat="server" CommandArgument='<%# Eval("ID_Transaccion") %>' CommandName="verDetalleCompra" NavigateUrl="~/webFormsUSER/verDetalleCompra.aspx">Ver detalle</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Nro Transaccion">
                                <ItemTemplate>
                                    <asp:Label ID="lblIdTransaccion" runat="server" Text='<%# Eval("ID_Transaccion") %>'></asp:Label>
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
                </div>
                <div class="ventas-por-mes">
                    <div class="div-elegir-anio">
                        <p>Cantidad de compras por mes: </p>
                        <asp:DropDownList ID="ddlAnios" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlAnios_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>
                    <asp:Chart ID="chartVentasPorMes" runat="server">
                        <Series>
                            <asp:Series Name="Series1">
                            </asp:Series>
                        </Series>
                        <ChartAreas>
                            <asp:ChartArea Name="ChartArea1">
                            </asp:ChartArea>
                        </ChartAreas>
                    </asp:Chart>
                </div>
            </div>
        </main>
    </form>
</body>
</html>
