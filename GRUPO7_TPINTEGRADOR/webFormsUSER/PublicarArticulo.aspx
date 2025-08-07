<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PublicarArticulo.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.webFormsUSER.PublicarArticulo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Publicar artículo</title>
    <link rel="stylesheet" type="text/css" href="/style.css"/>
    <style>

        main {
            display: flex;
            margin:auto;
            max-width: 900px;
            padding: 20px;
            box-sizing: border-box;
        }

        main > div {
            display: flex;
            flex-direction: column;
            color: white;
            height: 500px;
            margin: auto;
            padding: 25px;
            background-color: #333;
            width: 48%;
            justify-content: center;
            align-items: center;
            box-shadow: 2px 2px 3px 1px rgba(0,0,0,0.4);
            border: 1px solid #2f2f2f;
            border-radius: 4px;
        }

        .imagenArticulo{
            max-width: 100%; 
            max-height: 200px; 
            margin-top: 10px;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <asp:HyperLink ID="hlImgHome" runat="server" NavigateUrl="~/Home.aspx">
                <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px" />
            </asp:HyperLink>
              <p>Publicar Articulo</p>
            <nav>
                <asp:HyperLink ID="hlHome" runat="server" NavigateUrl="~/Home.aspx">Home</asp:HyperLink>
                <asp:HyperLink ID="hlPerfil" runat="server" NavigateUrl="~/Principal.aspx">Iniciar Sesion</asp:HyperLink>
                <asp:HyperLink ID="hlSesion" runat="server" NavigateUrl="~/Registro.aspx">Registrarse</asp:HyperLink>
            </nav>
        </header>
        <main>
            <div class="columna-1">
                <p>Nombre</p>
                <asp:TextBox ID="txtNombre" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre">Debe ingresar un nombre</asp:RequiredFieldValidator>
                <p>Descripción </p>
                <asp:TextBox ID="txtDescripcion" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvDescripcion" runat="server" ControlToValidate="txtDescripcion">Debe ingresar una descripción</asp:RequiredFieldValidator>
                <p>Precio </p>
                <asp:TextBox ID="txtPrecio" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPrecio" runat="server" ControlToValidate="txtPrecio">Ingrese un precio</asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revPrecio" runat="server" ControlToValidate="txtPrecio" ValidationExpression="^\d+$" ValidationGroup="Filtros">Debe de ser un valor numerico válido (Use . )</asp:RegularExpressionValidator>
            </div>
            <div class="columna-2">
                <p>Categoría </p>
                <asp:DropDownList ID="ddlCategorias" runat="server"></asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvCategoria" runat="server" ControlToValidate="ddlCategorias" InitialValue="-- Seleccionar Categoría --">Debe seleccionar una categoría</asp:RequiredFieldValidator>
                <p>Stock</p>
                <asp:TextBox ID="txtStock" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvStock" runat="server" ControlToValidate="txtStock">Ingrese un stock</asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revStock" runat="server" ControlToValidate="txtStock" ValidationExpression="^\d+$" ValidationGroup="Filtros">Debe ingresar un número válido.</asp:RegularExpressionValidator>
                <p>Imagen </p>
                <asp:FileUpload ID="fuImagenArticulo" runat="server"/>
                <asp:RequiredFieldValidator ID="rfvImagen" runat="server" ControlToValidate="fuImagenArticulo">Ingrese una imagen</asp:RequiredFieldValidator>
                <asp:Image ID="imagenArticulo" runat="server" />
                <asp:Label ID="lblMensaje" runat="server"></asp:Label>
                <asp:Button ID="btnPublicar" runat="server" Text="REALIZAR PUBLICACIÓN" class="button" Style="display:block" OnClick="btnPublicar_Click"/>
            
            </div>
        </main>
    </form>
</body>
</html>
