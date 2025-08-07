<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Principal.aspx.cs" Inherits="GRUPO7_TPINTEGRADOR.WebForm1" Theme="" %>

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
            align-items: center;
            font-family: Arial, Helvetica, sans-serif;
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
                Inicia Sesión</h1>

            <div class="sub-container">
            
                <div class="textBox">
                    <br />
                    Usuario:<br />
                    <asp:TextBox ID="txtUser" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvUsuarioLogin" runat="server" ControlToValidate="txtUser" ErrorMessage="Ingrese su usuario." ValidationGroup="GrupoLogin"></asp:RequiredFieldValidator>
                </div>
                <div class="textBox">
                    &nbsp;Contraseña:<br />
                    <asp:TextBox ID="txtPass" runat="server" TextMode="Password"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvContraseña" runat="server" ControlToValidate="txtPass" ErrorMessage="Debe ingresar una contraseña" ValidationGroup="GrupoLogin">Debe ingresar contraseña.</asp:RequiredFieldValidator>
                </div>

                &nbsp;<asp:Label ID="lblnoExiste" runat="server"></asp:Label>
                    <br />
                <asp:Button ID="btnInicio" runat="server" Height="44px" Text="Ingresar" Width="127px" ValidationGroup="GrupoLogin" OnClick="btnInicio_Click" />
                <br />
                <br />
                No tenés cuenta? <asp:HyperLink ID="hlRegistro" runat="server" NavigateUrl="~/Registro.aspx">Registrate</asp:HyperLink>

                

            </div>

        </div>
    </form>
</body>
</html>
