<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registro.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.Registro" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">
        
        *{
                margin: 0;
                padding: 0;
                box-sizing: border-box;
        }

        body{
            height: 100vh;
            width: 100%;
            background: #232323;
            display: flex;
            justify-content: center;
            font-family: Arial, Helvetica, sans-serif;
            align-items: center;
        }

        .container{
            background: #CECFC9;
            width: 400px;
            border-radius: 10px;
            padding: 27px;
        }

        .container h1{
            text-align: center;
            padding: 0 0 20px 0;
            border-bottom: 1px solid silver;
        }

        .container form{
            padding: 0 40px;
        }

    </style>

</head>
<body>
    <form id="form1" runat="server">
        <div class="container">

            <h1>
                <asp:Image ID="imgLogo" runat="server" src="images/logo.png" Height="43px" Width="50px"/>
                &nbsp;&nbsp;&nbsp;
                Registro</h1>

            <div class="sub-container">
            
                <div class="textBox">
                    Usuario:<br />
                    <asp:TextBox ID="txtUser" runat="server" ValidationGroup="GrupoRegistro"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvUsuarioRegistro" runat="server" ControlToValidate="txtUser" ErrorMessage="*" ValidationGroup="GrupoRegistro"></asp:RequiredFieldValidator>
                </div>
                <div class="textBox">
                    Contraseña:<br />
                    <asp:TextBox ID="txtPass" runat="server" TextMode="Password" ValidationGroup="GrupoRegistro"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPW" runat="server" ControlToValidate="txtPass" ErrorMessage="*" ValidationGroup="GrupoRegistro"></asp:RequiredFieldValidator>
                </div>
                <div class="textBox">
                    Repetir Contraseña:&nbsp;&nbsp;&nbsp; <br />
                    <asp:TextBox ID="txtRepite" runat="server" TextMode="Password" ValidationGroup="GrupoRegistro"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvRepite" runat="server" ControlToValidate="txtRepite" ErrorMessage="*" ValidationGroup="GrupoRegistro"></asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="cvRepite" runat="server" ControlToCompare="txtPass" ControlToValidate="txtRepite" ErrorMessage="Las contraseñas son diferentes" ValidationGroup="GrupoRegistro"></asp:CompareValidator>
                </div>
                <div class="textBox">
                    Mail:<br />
                    <asp:TextBox ID="txtMail" runat="server" ValidationGroup="GrupoRegistro"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMail" runat="server" ControlToValidate="txtMail" ErrorMessage="*" ValidationGroup="GrupoRegistro"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtMail" ErrorMessage="Ingrese un correo valido" ValidationExpression="^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"></asp:RegularExpressionValidator>
                </div>
                <div class="textBox">
                    Teléfono:<br />
                    <asp:TextBox ID="txtTel" runat="server" ValidationGroup="GrupoRegistro"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvTelefono" runat="server" ControlToValidate="txtTel" ErrorMessage="Debe ingresar un telefono" ValidationGroup="GrupoRegistro">*</asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="cvTelefono" runat="server" ControlToValidate="txtTel" ErrorMessage="Ingrese un numero valido" Operator="GreaterThan" Type="Integer" ValueToCompare="0"></asp:CompareValidator>
                </div>
                <div class="textBox">
                    Dirección:<br />
                    <asp:TextBox ID="txtDirec" runat="server" ValidationGroup="GrupoRegistro"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDireccion" runat="server" ControlToValidate="txtDirec" ErrorMessage="Debe ingresar una direccion" ValidationGroup="GrupoRegistro">*</asp:RequiredFieldValidator>
                </div>

                &nbsp;<asp:Label ID="lblExito" runat="server"></asp:Label>
                <br />
                <asp:Button ID="btnRegistrar" runat="server" Height="44px" Text="Registrar" Width="127px" ValidationGroup="GrupoRegistro" OnClick="btnRegistrar_Click" />


            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnVolver" runat="server" Height="44px" Text="Volver" Width="127px" OnClick="btnVolver_Click" ValidationGroup="GrupoBack"/>



            </div>

        </div>
    </form>
</body>
</html>
