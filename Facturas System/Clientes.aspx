<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Clientes.aspx.cs" Inherits="Facturas_System.Clientes" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Clientes</title>
    <link href="CSS/Estilo%20Menu.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <!-- Carnes al humo -->
        <div class="imagen-superior">
            <img src="Imagenes/Banner%202.jpeg" />
        </div>

   
        <ul>
            <li><a href="inicio.aspx">Inicio</a></li>
            <li><a href="clientes.aspx">Clientes</a></li>
            <li><a href="facturacion.aspx">Facturación</a></li>
        </ul>

       
        <div>
            <h1>NUEVO CLIENTE</h1>
        </div>

      
        <div style="text-align:center;">
            <asp:Label ID="Label5" runat="server" Text="Código:"></asp:Label><br />
            <asp:TextBox ID="TextBox1" runat="server" placeholder="Código"></asp:TextBox><br /><br />

            <asp:Label ID="Label6" runat="server" Text="Nombre:"></asp:Label><br />
            <asp:TextBox ID="TextBox2" runat="server" placeholder="Nombre"></asp:TextBox><br /><br />

            <asp:Label ID="Label8" runat="server" Text="Teléfono:"></asp:Label><br />
            <asp:TextBox ID="TextBox4" runat="server" placeholder="Teléfono"></asp:TextBox><br /><br />

            <asp:Label ID="Label7" runat="server" Text="Dirección:"></asp:Label><br />
            <asp:TextBox ID="TextBox3" runat="server" placeholder="Dirección"></asp:TextBox><br /><br />
        </div>

        
        <div style="text-align:center;">
            <asp:Button ID="Button1" runat="server" Text="Agregar Cliente" OnClick="btnAgregar_Click" CssClass="btn" />
            <asp:Button ID="Button2" runat="server" Text="Modificar Cliente" OnClick="btnModificar_Click" CssClass="btn" />
            <asp:Button ID="Button3" runat="server" Text="Borrar Cliente" OnClick="btnBorrar_Click" CssClass="btnEliminar" />
        </div>

 
    

 <div style="text-align:center;">
    <h2>Catálogo de Clientes</h2>

    <asp:GridView ID="GridView1" runat="server"
        AutoGenerateColumns="False"
        AutoGenerateSelectButton="True"
        OnSelectedIndexChanged="GridView1_SelectedIndexChanged"
        CssClass="gridview1">
        <Columns>
            <asp:BoundField DataField="ID" HeaderText="ID" />
            <asp:BoundField DataField="Nombre" HeaderText="Nombre" />
            <asp:BoundField DataField="Telefono" HeaderText="Teléfono" />
            <asp:BoundField DataField="Direccion" HeaderText="Dirección" />
           
        </Columns>
    </asp:GridView>
</div>


        <br /><br />

   <footer class="page-footer">
    <div class="footer-content">
        <p>Creado por: Sebastián Rodríguez Moreno</p>
        <p>Email: <a href="rodriguezsebas085@gmail.com">rodriguezsebas085@gmail.com</a></p>
        <p>&copy; Carnes y Cabinas al Humo Makoy ,Examen 2</p>
    </div>
</footer>



    </form>
</body>
</html>
