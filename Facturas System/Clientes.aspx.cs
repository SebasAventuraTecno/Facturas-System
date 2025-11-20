using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Facturas_System
{
    public partial class Clientes : System.Web.UI.Page
    {
        
        private string cadena = System.Configuration.ConfigurationManager.ConnectionStrings["Conexion"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarClientes();
            }
        }

        
        private void CargarClientes()
        {
            using (SqlConnection con = new SqlConnection(cadena))
            {
                string sql = "SELECT id, Nombre, Telefono, Direccion FROM Cliente";
                SqlCommand cmd = new SqlCommand(sql, con);
                con.Open();
                GridView1.DataSource = cmd.ExecuteReader();
                GridView1.DataBind();
            }
        }

       
        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cadena))
            {
                string sql = "INSERT INTO Cliente (Nombre, Telefono, Direccion) VALUES (@Nombre, @Telefono, @Direccion)";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@Nombre", TextBox2.Text.Trim());
                cmd.Parameters.AddWithValue("@Telefono", TextBox4.Text.Trim());
                cmd.Parameters.AddWithValue("@Direccion", TextBox3.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LimpiarCampos();
            CargarClientes();
        }

        
        protected void btnModificar_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TextBox1.Text)) return;

            int id;
            if (!int.TryParse(TextBox1.Text, out id)) return;

            using (SqlConnection con = new SqlConnection(cadena))
            {
                string sql = "UPDATE Cliente SET Nombre=@Nombre, Telefono=@Telefono, Direccion=@Direccion WHERE id=@Id";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@Nombre", TextBox2.Text.Trim());
                cmd.Parameters.AddWithValue("@Telefono", TextBox4.Text.Trim());
                cmd.Parameters.AddWithValue("@Direccion", TextBox3.Text.Trim());
                cmd.Parameters.AddWithValue("@Id", id);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LimpiarCampos();
            CargarClientes();
        }


        protected void btnBorrar_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TextBox1.Text)) return;

            int id;
            if (!int.TryParse(TextBox1.Text, out id)) return;

            using (SqlConnection con = new SqlConnection(cadena))
            {
                string sql = "UPDATE Cliente SET Activo=0 WHERE id=@Id";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@Id", id);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LimpiarCampos();
            CargarClientes();
        }




        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Cells[0] = botón Select, por eso los datos empiezan en Cells[1]
            TextBox1.Text = GridView1.SelectedRow.Cells[1].Text; // Código
            TextBox2.Text = GridView1.SelectedRow.Cells[2].Text; // Nombre
            TextBox4.Text = GridView1.SelectedRow.Cells[3].Text; // Teléfono
            TextBox3.Text = GridView1.SelectedRow.Cells[4].Text; // Dirección
        }

       
        private void LimpiarCampos()
        {
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";
        }
    }
}
