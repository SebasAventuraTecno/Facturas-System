<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Inicio.aspx.cs" Inherits="Facturas_System.Inicio" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Facturacion Carnes al Humo Makoy</title>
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
        <div>
            <h1>SISTEMA DE FACTURACIÓN</h1>
        </div>
        
        <div>
    <p>Bienvenido a CARNES AL HUMO MAKOY ,estamos listos para ayudar></p>
</div>


    <div class="cards">
    <div class="card">
        <a class="card-title" href="Clientes.aspx">Clientes</a>
        <p>Ver, agregar y editar clientes.</p>
    </div>
    <div class="card">
        <a class="card-title" href="Facturacion.aspx">Facturación</a>
        <p>Crear facturas y consultar historial.</p>
    </div>
    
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
