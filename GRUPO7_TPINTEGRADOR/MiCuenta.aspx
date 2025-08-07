<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MiCuenta.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.WebForm3" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Mi Perfil</title>
    <link rel="stylesheet" type="text/css" href="/style.css" />

    <style type="text/css">

        main {
            display: flex;
            align-items: center;
            height: 93vh;
            margin: 0;
        }

        h1{
            border-bottom: 2px solid white;
            padding-bottom: 8px;
        }

        .containerCuenta{
            width: 60%;
            background-color: #333;
            color: white;
            padding: 20px;
            margin: auto;
            box-shadow: 5px 5px 4px lightgrey;
        }

        .ingresar-contraseña{
            display: flex;
            justify-content: space-around;
        }

        .ingresar-contraseña > h3 {
            display: block;
        }

        ul{
            list-style: none;
            padding: 0;
            margin: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: space-around;
        }

        li {
            margin-bottom: 10px;
            text-align: left;
        }

        h3 {
            color: white;
        }

        .cambiar-contrasenia{
            margin-right: 196px;
        }

        input, button {
            margin-top: 5px;
            padding: 5px;
        }

        .botonCambiar{
            width: 170px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
         <header>
            <asp:Image ID="imgLogo" runat="server" src="/images/logo.png" Height="50px" Width="50px" />
              <p>Mi Cuenta</p>
              <nav>
                <asp:HyperLink ID="hlHome" runat="server" NavigateUrl="~/webFormsUSER/HomeUSUARIO.aspx">Home</asp:HyperLink>
                <asp:HyperLink ID="hlPerfil" runat="server" NavigateUrl="~/Principal.aspx">Iniciar Sesion</asp:HyperLink>
                <asp:HyperLink ID="hlSesion" runat="server" NavigateUrl="~/Registro.aspx">Registrarse</asp:HyperLink>
            </nav>
         </header>
        <main>
            <div class="containerCuenta">
                <h1>Editar datos personales:</h1>
                <div class="ingresar-contraseña">
                    <h3>Ingrese su contraseña para poder realizar modificaciones:</h3>
                    <asp:TextBox ID="txtIngresarPass" runat="server" TextMode="Password"></asp:TextBox>
                    <asp:Button ID="btnValidarMod" runat="server" OnClick="btnValidarMod_Click" Text="Validar Modificación" class="botonCambiar"/>
                </div>
                <ul>
                    <li>
                        <h3>Cambiar Mail:</h3>
                        <asp:TextBox ID="txtMail" runat="server" ValidationGroup="GrupoMail"></asp:TextBox>
                        <asp:Button ID="btnMail" runat="server" OnClick="btnMail_Click" Text="Cambiar Mail" ValidationGroup="GrupoMail" class="botonCambiar"/>
                        <asp:RegularExpressionValidator ID="revMail" runat="server" ControlToValidate="txtMail" ErrorMessage="Ingrese un mail válido" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="GrupoMail">**</asp:RegularExpressionValidator>
                        <asp:RequiredFieldValidator ID="rfvMail" runat="server" ControlToValidate="txtMail" ErrorMessage="Ingrese un mail" ForeColor="Red" ValidationGroup="GrupoMail">*</asp:RequiredFieldValidator>
                        <asp:ValidationSummary ID="vsModificarMail" runat="server" ValidationGroup ="GrupoMail" />
                    </li>
                    <li class="cambiar-contrasenia">
                        <h3>Cambiar Contraseña:</h3>
                        <asp:TextBox ID="txtPass" runat="server" ValidationGroup="GrupoPass" TextMode="Password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfv0" runat="server" ControlToValidate="txtPass" ErrorMessage="Debe ingresar una contraseña" ForeColor="Red" ValidationGroup="GrupoPass">*</asp:RequiredFieldValidator>
                        
                    </li>
                    <li>
                        <h3>Repetir Contraseña:</h3>
                        <asp:TextBox ID="txtRepite" runat="server" ValidationGroup="GrupoPass" TextMode="Password"></asp:TextBox>
                        <asp:ValidationSummary ID="vsModificarPass" runat="server" ValidationGroup="GrupoPass" />
                        <asp:Button  ID="btnPass" runat="server" OnClick="btnPass_Click" Text="Cambiar contraseña" ValidationGroup="GrupoPass" class="botonCambiar"/>
                        
                        <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="txtRepite" ErrorMessage="Debe repetir la contraseña" ForeColor="Red" ValidationGroup="GrupoPass">*</asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvRepite" runat="server" ControlToCompare="txtPass" ControlToValidate="txtRepite" ErrorMessage="Las contraseñas no son iguales" ForeColor="Red" ValidationGroup="GrupoPass">**</asp:CompareValidator>
                        
                    </li>
                    <li>
                        <h3>Cambiar Teléfono:</h3>
                        <asp:TextBox ID="txtTel" runat="server" ValidationGroup="GrupoTel"></asp:TextBox>
                        <asp:Button ID="btnTel" runat="server" OnClick="btnTel_Click" Text="Cambiar teléfono" ValidationGroup="GrupoTel" class="botonCambiar"/>
                        <asp:CompareValidator ID="cvTel" runat="server" ControlToValidate="txtTel" ErrorMessage="Número de teléfono inválido" ForeColor="Red" Operator="GreaterThan" ValidationGroup="GrupoTel" ValueToCompare="0">**</asp:CompareValidator>
                        <asp:RegularExpressionValidator ID="revTelefono" runat="server" ControlToValidate="txtTel" ErrorMessage="Sólo se permiten números" ForeColor="Red" ValidationGroup="GrupoTel" ValidationExpression="^[0-9]*$">*</asp:RegularExpressionValidator>
                        <asp:RequiredFieldValidator ID="rfv2" runat="server" ControlToValidate="txtTel" ErrorMessage="Debe ingresar un teléfono" ForeColor="Red" ValidationGroup="GrupoTel">*</asp:RequiredFieldValidator>
                        <asp:ValidationSummary ID="vsModificarTel" runat="server" ValidationGroup="GrupoTel" />
                    </li>
                    <li>
                        <h3>Cambiar dirección:</h3>
                        <asp:TextBox ID="txtDirec" runat="server" ValidationGroup="GrupoDirec"></asp:TextBox>
                        <asp:Button ID="btnDirec" runat="server" OnClick="btnDirec_Click" Text="Cambiar dirección" ValidationGroup="GrupoDirec" class="botonCambiar"/>
                        <asp:RequiredFieldValidator ID="rfvDirec" runat="server" ControlToValidate="txtDirec" ErrorMessage="Debe ingresar una dirección" ForeColor="Red" ValidationGroup="GrupoDirec">*</asp:RequiredFieldValidator>
                        <asp:ValidationSummary ID="vsModificarDirec" runat="server" ValidationGroup="GrupoDirec" />
                    </li>
                </ul>
                <asp:Label ID="lblMensaje" runat="server"></asp:Label>
            </div>
        </main>
    </form>
</body>
</html>
