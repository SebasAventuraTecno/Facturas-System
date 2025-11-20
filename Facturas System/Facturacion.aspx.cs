using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Facturas_System
{
    public partial class Facturacion : System.Web.UI.Page
    {
        string cadena = "Data Source=SEBASTIANRO308E;Initial Catalog=Facturacion;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarClientes();
                CargarFacturas();
                CargarDetalle();
            }
        }

        private void CargarClientes()
        {
            using (SqlConnection con = new SqlConnection(cadena))
            {
                SqlCommand cmd = new SqlCommand("SELECT id, Nombre FROM Cliente", con);
                con.Open();
                ddlCliente.DataSource = cmd.ExecuteReader();
                ddlCliente.DataTextField = "Nombre";
                ddlCliente.DataValueField = "id";
                ddlCliente.DataBind();
                ddlCliente.Items.Insert(0, new System.Web.UI.WebControls.ListItem("--Seleccione--", "0"));
            }
        }

        
        protected void btnGenerarFactura_Click(object sender, EventArgs e)
        {
            if (ddlCliente.SelectedValue == "0") return;

            int facturaId = 0;

            
            using (SqlConnection con = new SqlConnection(cadena))
            {
                string sqlFactura = "INSERT INTO Factura (cajero, idcliente) OUTPUT INSERTED.id VALUES (@cajero, @idcliente)";
                SqlCommand cmd = new SqlCommand(sqlFactura, con);
                cmd.Parameters.AddWithValue("@cajero", txtCajero.Text);
                cmd.Parameters.AddWithValue("@idcliente", ddlCliente.SelectedValue);
                con.Open();
                facturaId = (int)cmd.ExecuteScalar();
            }

            decimal precio = 0;
            int cantidad = 0;
            decimal.TryParse(txtPrecio.Text, out precio);
            int.TryParse(txtCantidad.Text, out cantidad);
            decimal subtotal = precio * cantidad;

            using (SqlConnection con = new SqlConnection(cadena))
            {
                string sqlDetalle = @"INSERT INTO DetalleFactura (id, articulo, precio, cantidad, subtotal)
                                      VALUES (@idFactura, @articulo, @precio, @cantidad, @subtotal)";
                SqlCommand cmd = new SqlCommand(sqlDetalle, con);
                cmd.Parameters.AddWithValue("@idFactura", facturaId);
                cmd.Parameters.AddWithValue("@articulo", txtArticulo.Text);
                cmd.Parameters.AddWithValue("@precio", precio);
                cmd.Parameters.AddWithValue("@cantidad", cantidad);
                cmd.Parameters.AddWithValue("@subtotal", subtotal);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            
            txtCajero.Text = "";
            txtArticulo.Text = "";
            txtPrecio.Text = "";
            txtCantidad.Text = "";

            
            CargarFacturas();
            CargarDetalle();
        }

        
        private void CargarFacturas()
        {
            using (SqlConnection con = new SqlConnection(cadena))
            {
                string sql = @"SELECT f.id, f.fecha, f.cajero, c.Nombre AS Cliente
                               FROM Factura f
                               INNER JOIN Cliente c ON f.idcliente = c.id";
                SqlDataAdapter da = new SqlDataAdapter(sql, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridViewFacturas.DataSource = dt;
                GridViewFacturas.DataBind();
            }
        }

        
        private void CargarDetalle()
        {
            using (SqlConnection con = new SqlConnection(cadena))
            {
                string sql = @"SELECT d.id AS FacturaID, d.articulo, d.precio AS Precio, d.cantidad, d.subtotal
                               FROM DetalleFactura d";
                SqlDataAdapter da = new SqlDataAdapter(sql, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridViewDetalle.DataSource = dt;
                GridViewDetalle.DataBind();
            }
        }

        // Aqui si use ayuda de IA ,por que no entendi bien el problema

        protected void GridViewDetalle_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            // Obtiene el ID de la factura a borrar
            int idFactura = Convert.ToInt32(GridViewDetalle.DataKeys[e.RowIndex].Value);

            using (SqlConnection con = new SqlConnection(cadena))
            {
                con.Open();

                // 1. Borra los detalles de la factura
                string deleteDetalle = "DELETE FROM DetalleFactura WHERE id=@FacturaID";
                SqlCommand cmdDetalle = new SqlCommand(deleteDetalle, con);
                cmdDetalle.Parameters.AddWithValue("@FacturaID", idFactura);
                cmdDetalle.ExecuteNonQuery();

                // 2. Borra la factura
                string deleteFactura = "DELETE FROM Factura WHERE id=@FacturaID";
                SqlCommand cmdFactura = new SqlCommand(deleteFactura, con);
                cmdFactura.Parameters.AddWithValue("@FacturaID", idFactura);
                cmdFactura.ExecuteNonQuery();
            }

            // 3. Recargar GridViews
            CargarDetalle();
            CargarFacturas();
        }


    }
}
