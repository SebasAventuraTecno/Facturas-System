using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Facturas_System
{
    public partial class Inicio : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

    }

    public class Conexion
    {
        private string cadena;

        public Conexion()
        {
            cadena = ConfigurationManager.ConnectionStrings["Conexion"].ConnectionString;
        }

        public SqlConnection Conectar()
        {
            SqlConnection con = new SqlConnection(cadena);
            return con;
        }
    }
}



