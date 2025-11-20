<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Facturacion.aspx.cs" Inherits="Facturas_System.Facturacion" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Facturación</title>
    <link href="CSS/Estilo%20Menu.css" rel="stylesheet" />
    
</head>
<body>
    <form id="form1" runat="server">
        
        <div class="imagen-superior">
            <img src="Imagenes/Banner%202.jpeg" />
        </div>

        
        <ul>
            <li><a href="inicio.aspx">Inicio</a></li>
            <li><a href="clientes.aspx">Clientes</a></li>
            <li><a href="facturacion.aspx">Facturación</a></li>
        </ul>

        <div class="contenedor">
            <h1>Generar Factura</h1>

            <label>Cajero:</label>
            <asp:TextBox ID="txtCajero" runat="server"></asp:TextBox>

            <label>Cliente:</label>
            <asp:DropDownList ID="ddlCliente" runat="server"></asp:DropDownList>

            <hr />

            <h2>Detalle</h2>
            <label>Artículo:</label>
            <asp:TextBox ID="txtArticulo" runat="server"></asp:TextBox>

            <label>Precio:</label>
            <asp:TextBox ID="txtPrecio" runat="server"></asp:TextBox>

            <label>Cantidad:</label>
            <asp:TextBox ID="txtCantidad" runat="server"></asp:TextBox>
            <br />
            <asp:Button ID="btnGenerarFactura" runat="server" Text="Generar Factura" OnClick="btnGenerarFactura_Click" />

            <br />

            <h2>Facturas Generadas</h2>
            <asp:GridView ID="GridViewFacturas" runat="server" AutoGenerateColumns="False" CssClass="gridview">
                <Columns>
                    <asp:BoundField DataField="id" HeaderText="ID" />
                    <asp:BoundField DataField="fecha" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                    <asp:BoundField DataField="cajero" HeaderText="Cajero" />
                    <asp:BoundField DataField="Cliente" HeaderText="Cliente" />
                </Columns>
            </asp:GridView>

            <h2>Detalles</h2>
    <asp:GridView ID="GridViewDetalle" runat="server" AutoGenerateColumns="False" CssClass="gridview"
    DataKeyNames="FacturaID"
    OnRowDeleting="GridViewDetalle_RowDeleting">
    <Columns>
        <asp:BoundField DataField="FacturaID" HeaderText="Factura ID" />
        <asp:BoundField DataField="articulo" HeaderText="Artículo" />
        <asp:BoundField DataField="Precio" HeaderText="Precio" DataFormatString="{0:N2}" HtmlEncode="false" />
        <asp:BoundField DataField="cantidad" HeaderText="Cantidad" />
        <asp:BoundField DataField="subtotal" HeaderText="Subtotal" DataFormatString="{0:N2}" HtmlEncode="false" />
        <asp:CommandField ShowDeleteButton="True" DeleteText="Borrar" />
    </Columns>
</asp:GridView>
        </div>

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
